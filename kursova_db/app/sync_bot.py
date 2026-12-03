import argparse
import hashlib
import json
import os
import shutil
import sqlite3
import sys
import tempfile
import time
from urllib.parse import parse_qsl, urlencode, urlparse, urlunparse

_TRACKING = {"fbclid", "gclid", "igshid", "ref", "mc_cid", "mc_eid"}
KINDS = {"news", "trailer", "freebie", "steam", "digest"}
STAT = {"draft", "scheduled", "published", "deleted"}
MEDIA = {"photo", "video", "animation", "youtube"}
STATE_FILE = os.environ.get("SYNC_STATE", "/state/sync.json")


def q(v):
    if v is None: return "NULL"
    if isinstance(v, bool): return "TRUE" if v else "FALSE"
    if isinstance(v, (int, float)): return str(v)
    return "'" + str(v).replace("\x00", "").replace("'", "''") + "'"


def ts(v):
    return "NULL" if v in (None, "", 0) else f"to_timestamp({int(v)})"


def normalize_url(url):
    url = (url or "").strip()
    try:
        p = urlparse(url); host = p.netloc.lower()
        host = host[4:] if host.startswith("www.") else host
        query = urlencode(sorted((k, v) for k, v in parse_qsl(p.query)
                                 if not k.lower().startswith("utm_") and k.lower() not in _TRACKING))
        return urlunparse(("", host, p.path.rstrip("/"), "", query, "")).lstrip("/")
    except Exception:
        return url.lower()


def canon(code):
    raw = (code or "").lower()
    c = "".join(ch if (ch.isascii() and ch.isalnum()) or ch == "_" else "_" for ch in raw) or "unknown"
    for base in ("freebie", "steam", "digest"):
        if c.startswith(base): return base
    if not raw.isascii():
        return "s_" + hashlib.md5(raw.encode("utf-8")).hexdigest()[:10]
    return c


def cut(v, n):
    return v if v is None or len(str(v)) <= n else str(v)[: n - 1] + "…"


def urlkey(v):
    v = v or ""
    return v if len(v) <= 600 else v[:580] + "~" + hashlib.md5(v.encode("utf-8")).hexdigest()[:16]


def snapshot(db_path):
    tmp = tempfile.mkdtemp(prefix="botdb_")
    dst = os.path.join(tmp, "bot.db")
    src = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True, timeout=30)
    try:
        out = sqlite3.connect(dst)
        src.backup(out)
        out.close()
    finally:
        src.close()
    return dst, tmp


sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tagging import TAGS, tags_for


def build_sql(db_path, channel="batonchiknews"):
    con = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True); con.row_factory = sqlite3.Row

    def table_exists(name):
        return con.execute("SELECT 1 FROM sqlite_master WHERE type='table' AND name=?", (name,)).fetchone() is not None

    def rows(sql):
        return [dict(r) for r in con.execute(sql)]

    out = ["SET client_min_messages = warning;", "BEGIN;"]
    stats = {}


    adm = rows("SELECT * FROM admins ORDER BY added_at, user_id") if table_exists("admins") else []
    for i, a in enumerate(adm):
        out.append(f"INSERT INTO admin_user (telegram_id, name, role, added_at) VALUES ({a['user_id']}, {q(cut(a['name'] or '', 100))}, "
                   f"{q('owner' if i == 0 else 'editor')}, {ts(a['added_at'])}) "
                   f"ON CONFLICT (telegram_id) DO UPDATE SET name = EXCLUDED.name;")
    stats["адміністратори"] = len(adm)


    cs = rows("SELECT * FROM custom_sources") if table_exists("custom_sources") else []
    for s in cs:
        kind = s["kind"] if s["kind"] in ("rss", "telegram", "youtube", "reddit") else "rss"
        out.append(f"INSERT INTO source (code, name, url, kind, category, rating, is_ukrainian, created_at) VALUES "
                   f"({q(canon(s['id']))}, {q(cut(s['name'], 100))}, {q(cut(s['url'], 500))}, {q(kind)}, "
                   f"{q(s.get('category') or 'news')}, {s['rating']}, {q(bool(s['ukrainian']))}, {ts(s['created_at'])}) "
                   f"ON CONFLICT (code) DO NOTHING;")
    stats["власні джерела"] = len(cs)


    hist = rows("SELECT * FROM history") if table_exists("history") else []
    drafts = rows("SELECT * FROM drafts") if table_exists("drafts") else []
    codes = {r["source_id"] for r in hist if r["source_id"]} | {d["source_id"] for d in drafts if d.get("source_id")}
    names = {d["source_id"]: (d.get("source_name") or d["source_id"], d.get("source_url") or "")
             for d in drafts if d.get("source_id")}
    for c in sorted({canon(x) for x in codes}):
        nm, url = names.get(c, (c, ""))
        out.append(f"INSERT INTO source (code, name, url, kind, is_active) SELECT {q(c)}, {q(cut(nm, 100))}, {q(cut(url or 'internal://' + c, 500))}, "
                   f"'rss', FALSE WHERE NOT EXISTS (SELECT 1 FROM source WHERE code = {q(c)});")

    def src(code):
        return f"(SELECT source_id FROM source WHERE code = {q(canon(code))})"

    texts = {}


    st = {"seen": "seen", "rejected": "rejected", "published": "published"}
    for h in hist:
        out.append(f"INSERT INTO article (source_id, url_norm, title, fetched_at, status) VALUES "
                   f"({src(h['source_id'])}, {q(urlkey(h['url_norm']))}, {q(cut(h['title'], 500))}, {ts(h['created_at'])}, {q(st.get(h['status'], 'seen'))}) "
                   f"ON CONFLICT (url_norm) DO UPDATE SET status = CASE WHEN article.status IN ('selected', 'published') "
                   f"THEN article.status ELSE EXCLUDED.status END;")
    for h in hist:
        texts[urlkey(h['url_norm'])] = h['title'] or ''
    stats["історія новин"] = len(hist)


    out.append("ALTER TABLE publication DISABLE TRIGGER trg_publication_sync;")
    npub = 0
    for d in drafts:
        a_ref = "NULL"
        if d.get("news_url"):
            un = urlkey(normalize_url(d["news_url"]))
            out.append(f"INSERT INTO article (source_id, url_norm, title, content, image_url, published_at, fetched_at, status, buzz, viral_score) VALUES "
                       f"({src(d['source_id'])}, {q(un)}, {q(cut(d.get('news_title') or d['news_url'], 500))}, {q(d.get('news_content'))}, "
                       f"{q(cut(d.get('news_image') or d.get('image_url'), 1000))}, {ts(d.get('news_ts'))}, {ts(d['created_at'])}, "
                       f"{q('published' if d['status'] == 'published' else 'selected')}, "
                       f"{max(1, int(d.get('buzz') or 1))}, {min(10, max(0, int(d.get('viral') or 0)))}) "
                       f"ON CONFLICT (url_norm) DO UPDATE SET content = EXCLUDED.content, status = EXCLUDED.status, "
                       f"buzz = EXCLUDED.buzz, viral_score = EXCLUDED.viral_score;")
            a_ref = f"(SELECT article_id FROM article WHERE url_norm = {q(un)})"
            texts[un] = (d.get('news_title') or '') + ' ' + (d.get('news_content') or '')[:1500]
        status = d["status"] if d["status"] in STAT else "draft"
        if status == "scheduled" and not d.get("publish_at"): status = "draft"
        mt = (d.get("media_type") if d.get("media_type") in MEDIA else "photo") if d.get("media_url") else None
        out.append(f"INSERT INTO draft (draft_id, article_id, kind, body, media_type, media_url, status, is_edited, publish_at, created_at, updated_at) VALUES "
                   f"({d['id']}, {a_ref}, {q(d.get('kind') if d.get('kind') in KINDS else 'news')}, {q(d['body'] or '(порожньо)')}, {q(mt)}, "
                   f"{q(cut(d.get('media_url'), 1000) if mt else None)}, {q(status)}, {q(bool(d.get('edited')))}, "
                   f"{ts(d.get('publish_at'))}, {ts(d['created_at'])}, {ts(d.get('published_at') or d['created_at'])}) "
                   f"ON CONFLICT (draft_id) DO UPDATE SET article_id = EXCLUDED.article_id, kind = EXCLUDED.kind, body = EXCLUDED.body, "
                   f"media_type = EXCLUDED.media_type, media_url = EXCLUDED.media_url, status = EXCLUDED.status, "
                   f"is_edited = EXCLUDED.is_edited, publish_at = EXCLUDED.publish_at;")
        if status == "published" and d.get("published_at"):
            npub += 1
            msg = d.get("channel_msg_id") or -d["id"]
            out.append(f"INSERT INTO publication (draft_id, channel_id, channel_msg_id, published_at, views, views_24h, reactions) VALUES "
                       f"({d['id']}, (SELECT channel_id FROM channel WHERE handle = {q(channel)}), {msg}, {ts(d['published_at'])}, "
                       f"{max(0, int(d.get('views') or 0))}, {('NULL' if d.get('views_24h') is None else max(0, int(d['views_24h'])))}, "
                       f"{max(0, int(d.get('reactions') or 0))}) "
                       f"ON CONFLICT (draft_id) DO UPDATE SET channel_msg_id = EXCLUDED.channel_msg_id, views = GREATEST(publication.views, EXCLUDED.views), "
                       f"views_24h = COALESCE(EXCLUDED.views_24h, publication.views_24h), reactions = GREATEST(publication.reactions, EXCLUDED.reactions);")
    out.append("ALTER TABLE publication ENABLE TRIGGER trg_publication_sync;")
    stats["чернетки"] = len(drafts); stats["публікації"] = npub


    out.append("INSERT INTO tag (name, tag_type) VALUES " + ", ".join(f"({q(n)}, {q(tp)})" for n, tp, _ in TAGS)
               + " ON CONFLICT (name) DO NOTHING;")
    pairs = [(u, t) for u, txt in texts.items() for t in tags_for(txt)]
    for i in range(0, len(pairs), 300):
        vals = ", ".join(f"({q(u)}, {q(t)})" for u, t in pairs[i:i + 300])
        out.append("INSERT INTO article_tag (article_id, tag_id) SELECT a.article_id, t.tag_id FROM (VALUES " + vals
                   + ") v(url_norm, tag) JOIN article a ON a.url_norm = v.url_norm JOIN tag t ON t.name = v.tag ON CONFLICT DO NOTHING;")
    stats["зв'язків новина–тег"] = len(pairs)

    for tbl, col in (("article", "article_id"), ("draft", "draft_id"), ("publication", "publication_id"), ("source", "source_id"), ("tag", "tag_id")):
        out.append(f"SELECT setval(pg_get_serial_sequence('{tbl}', '{col}'), COALESCE((SELECT max({col}) FROM {tbl}), 1));")
    out.append("COMMIT;")
    con.close()
    return "\n".join(out) + "\n", stats


def write_state(**kw):
    try:
        os.makedirs(os.path.dirname(STATE_FILE), exist_ok=True)
        with open(STATE_FILE, "w", encoding="utf-8") as f:
            json.dump(kw, f, ensure_ascii=False)
    except OSError:
        pass


def sync_once(db_path, channel):
    import db
    snap, tmp = snapshot(db_path)
    try:
        sql, stats = build_sql(snap, channel)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    with db.connect() as con:
        con.execute(sql)
    return stats


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("db")
    ap.add_argument("--channel", default=os.environ.get("CHANNEL_HANDLE", "batonchiknews"))
    ap.add_argument("--loop", type=int, default=0, help="інтервал у секундах; 0 — один раз")
    ap.add_argument("--once", action="store_true")
    ap.add_argument("--sql-only", action="store_true")
    a = ap.parse_args()
    if a.sql_only:
        sql, stats = build_sql(a.db, a.channel)
        sys.stdout.write(sql)
        sys.stderr.write("Синхронізація: " + ", ".join(f"{k}={v}" for k, v in stats.items()) + "\n")
        return
    while True:
        t0 = time.time()
        if not os.path.exists(a.db):
            write_state(ok=False, ts=int(t0), error=f"файл бази бота не знайдено: {a.db}")
            print(f"[sync] немає файла {a.db} — чекаю", flush=True)
        else:
            try:
                stats = sync_once(a.db, a.channel)
                write_state(ok=True, ts=int(time.time()), stats=stats, seconds=round(time.time() - t0, 1))
                print("[sync] ок:", ", ".join(f"{k}={v}" for k, v in stats.items()), flush=True)
            except Exception as e:
                write_state(ok=False, ts=int(time.time()), error=str(e)[:300])
                print(f"[sync] помилка: {e}", flush=True)
        if not a.loop:
            return
        time.sleep(a.loop)


if __name__ == "__main__":
    main()
