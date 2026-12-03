import csv
import io
import json
import os
import re
import time
from datetime import date, datetime
from decimal import Decimal

import psycopg
from flask import Flask, Response, abort, flash, redirect, render_template, request, url_for

import db

app = Flask(__name__)


_AUTH_USER = os.environ.get("APP_USER", "")
_AUTH_PASS = os.environ.get("APP_PASSWORD", "")


@app.before_request
def _require_auth():
    if not (_AUTH_USER and _AUTH_PASS):
        return None
    a = request.authorization
    if a and a.username == _AUTH_USER and a.password == _AUTH_PASS:
        return None
    return Response("Потрібен вхід", 401, {"WWW-Authenticate": 'Basic realm="Batonchik DB"'})
app.secret_key = os.environ.get("SECRET_KEY", "kursova-demo-key")
SYNC_STATE = os.environ.get("SYNC_STATE", "/state/sync.json")
DEMO = os.environ.get("LOAD_DEMO", "0") == "1"
PAGE = 25
QUERIES_FILE = os.environ.get("QUERIES_FILE", os.path.join(os.path.dirname(__file__), "..", "queries", "queries.sql"))

TABLE_UA = {"source": "Джерела", "article": "Новини", "tag": "Теги", "article_tag": "Новини–теги", "admin_user": "Адміністратори",
            "channel": "Канали", "draft": "Чернетки", "publication": "Публікації"}
NAV_ORDER = ["source", "article", "tag", "article_tag", "draft", "publication", "channel", "admin_user"]
CAST = {"int2": "smallint", "int4": "integer", "int8": "bigint", "numeric": "numeric", "bool": "boolean",
        "timestamptz": "timestamptz", "date": "date", "jsonb": "jsonb"}


def err_text(e: Exception) -> str:
    diag = getattr(e, "diag", None)
    msg = (getattr(diag, "message_primary", None) or str(e)).strip()
    det = getattr(diag, "message_detail", None)
    return msg + (f" ({det})" if det else "")


def table_or_404(t: str) -> dict:
    sch = db.schema()
    if t not in sch:
        abort(404)
    return sch[t]


def pk_of(row: dict, tmeta: dict) -> str:
    return "~".join(str(row[c]) for c in tmeta["pk"])


def split_pk(tmeta: dict, key: str) -> list:
    parts = key.split("~")
    if len(parts) != len(tmeta["pk"]):
        abort(404)
    return parts


def colmap(tmeta):
    return {c["name"]: c for c in tmeta["columns"]}


def param(c):
    cast = CAST.get(c["base"])
    return f"CAST(%s AS {cast})" if cast else "%s"


def fmt(v):
    if v is None: return ""
    if isinstance(v, bool): return "✓" if v else "—"
    if isinstance(v, datetime): return v.strftime("%Y-%m-%d %H:%M")
    if isinstance(v, date): return v.isoformat()
    if isinstance(v, Decimal): return f"{v:f}".rstrip("0").rstrip(".") if "." in f"{v:f}" else f"{v:f}"
    if isinstance(v, (dict, list)): return json.dumps(v, ensure_ascii=False)
    return str(v)


def input_value(v):
    if v is None: return ""
    if isinstance(v, datetime): return v.strftime("%Y-%m-%dT%H:%M")
    if isinstance(v, (dict, list)): return json.dumps(v, ensure_ascii=False)
    if isinstance(v, bool): return "on" if v else ""
    return str(v)


app.jinja_env.filters["fmt"] = fmt
app.jinja_env.globals["TABLE_UA"] = TABLE_UA


def ago(ts_):
    d = max(0, int(time.time()) - int(ts_))
    if d < 90: return "щойно"
    if d < 3600: return f"{d // 60} хв тому"
    if d < 86400: return f"{d // 3600} год тому"
    return f"{d // 86400} дн. тому"


def sync_state():
    try:
        with open(SYNC_STATE, encoding="utf-8") as f:
            st = json.load(f)
        st["ago"] = ago(st["ts"]) if st.get("ts") else ""
        return st
    except (OSError, ValueError):
        return None


app.jinja_env.filters["thousands"] = lambda v: f"{int(v or 0):,}".replace(",", "\u00a0")


@app.context_processor
def nav():
    sch = db.schema()
    tabs = [t for t in NAV_ORDER if t in sch]
    counts = {}
    try:
        with db.connect() as con:
            sql = " UNION ALL ".join(f"SELECT '{t}' AS tbl, count(*) AS n FROM {db.ident(t)}" for t in tabs)
            counts = {r["tbl"]: r["n"] for r in con.execute(sql).fetchall()}
    except psycopg.Error:
        pass
    return {"nav_tables": tabs, "nav_counts": counts, "demo_mode": DEMO}


def fk_options(con, ref_table: str, ref_col: str):
    label = db.LABELS.get(ref_table, ref_col)
    order = f"{db.ident(ref_col)} DESC" if ref_table in ("article", "draft") else "2"
    sql = (f"SELECT {db.ident(ref_col)} AS value, left({db.ident(label)}::text, 70) AS label "
           f"FROM {db.ident(ref_table)} ORDER BY {order} LIMIT 1000")
    return [(r["value"], f"{r['value']} · {r['label']}") for r in con.execute(sql).fetchall()]


def build_form(con, tmeta, values: dict, creating: bool):
    fields = []
    for c in tmeta["columns"]:
        n = c["name"]
        if n == "updated_at" or (creating and c["is_identity"]):
            continue
        f = {"name": n, "comment": c["comment"], "required": c["notnull"] and not c["col_default"] and not c["is_identity"],
             "readonly": (not creating and n in tmeta["pk"]), "value": input_value(values.get(n)), "kind": "text", "options": None,
             "default": c["col_default"]}
        m = re.search(r"\((\d+)\)", c["type"])
        f["maxlength"] = int(m.group(1)) if m and c["base"] == "varchar" else None
        if n in tmeta["fks"]:
            f["kind"], f["options"] = "select", fk_options(con, *tmeta["fks"][n])
        elif n in tmeta["options"]:
            f["kind"], f["options"] = "select", [(o, o) for o in tmeta["options"][n]]
        elif c["base"] == "bool":
            f["kind"] = "checkbox"
            if creating and not values:
                f["value"] = "on" if (c["col_default"] or "").lower() == "true" else ""
        elif c["base"] in ("int2", "int4", "int8"):
            f["kind"] = "number"
        elif c["base"] == "numeric":
            f["kind"], f["step"] = "number", "any"
        elif c["base"] == "timestamptz":
            f["kind"] = "datetime-local"
        elif c["base"] == "text" or c["base"] == "jsonb":
            f["kind"] = "textarea"
        if f["kind"] == "select" and not f["required"]:
            f["options"] = [("", "— не вибрано —")] + f["options"]
        fields.append(f)
    return fields


def collect(tmeta, form, creating: bool):
    out = []
    for c in tmeta["columns"]:
        n = c["name"]
        if n == "updated_at" or (creating and c["is_identity"]) or (not creating and n in tmeta["pk"]):
            continue
        if c["base"] == "bool":
            out.append((n, param(c), n in form))
            continue
        raw = (form.get(n) or "").strip() if c["base"] != "text" else (form.get(n) or "")
        if raw == "" or (c["base"] == "text" and not raw.strip()):
            if creating:
                continue
            if c["notnull"]:
                continue
            out.append((n, "%s", None))
            continue
        if c["base"] == "jsonb":
            json.loads(raw)
        out.append((n, param(c), raw))
    return out


ANCHOR = "COALESCE((SELECT max(published_at AT TIME ZONE 'Europe/Kyiv')::date FROM publication), current_date)"


@app.route("/")
def index():
    with db.connect() as con:
        kpi = con.execute(f"""
            SELECT (SELECT count(*) FROM publication) AS pubs,
                   (SELECT count(*) FROM publication WHERE (published_at AT TIME ZONE 'Europe/Kyiv')::date > {ANCHOR} - 7) AS pubs7,
                   (SELECT COALESCE(sum(views), 0) FROM publication) AS views,
                   (SELECT COALESCE(round(avg(views) FILTER (WHERE views > 0)), 0) FROM publication) AS avg_views,
                   (SELECT COALESCE(sum(reactions), 0) FROM publication) AS reactions,
                   (SELECT count(*) FROM v_draft_queue) AS queue,
                   (SELECT count(*) FROM source WHERE is_active) AS sources,
                   (SELECT count(*) FROM article) AS articles,
                   (SELECT subscribers FROM channel ORDER BY channel_id LIMIT 1) AS subs""").fetchone()
        days = con.execute(f"""
            SELECT d::date AS day, count(p.publication_id) AS posts, COALESCE(sum(p.views), 0) AS views
              FROM generate_series({ANCHOR} - 29, {ANCHOR}, interval '1 day') d
              LEFT JOIN publication p ON (p.published_at AT TIME ZONE 'Europe/Kyiv')::date = d::date
             GROUP BY 1 ORDER BY 1""").fetchall()
        top_sources = con.execute("""
            SELECT s.name, count(*) AS posts, round(avg(p.views)) AS avg_views
              FROM publication p JOIN draft d ON d.draft_id = p.draft_id
              JOIN article a ON a.article_id = d.article_id JOIN source s ON s.source_id = a.source_id
             GROUP BY s.name ORDER BY avg(p.views) DESC, count(*) DESC LIMIT 8""").fetchall()
        hours = con.execute("""
            SELECT h, COALESCE(round(avg(p.views)), 0) AS avg_views, count(p.publication_id) AS posts
              FROM generate_series(0, 23) h
              LEFT JOIN publication p ON extract(hour FROM p.published_at AT TIME ZONE 'Europe/Kyiv') = h
             GROUP BY h ORDER BY h""").fetchall()
        kinds = con.execute("""
            SELECT d.kind, count(*) AS posts, round(avg(p.views)) AS avg_views
              FROM publication p JOIN draft d ON d.draft_id = p.draft_id GROUP BY d.kind ORDER BY 3 DESC""").fetchall()
        best = con.execute("""
            SELECT p.published_at, COALESCE(a.title, left(d.body, 90)) AS title, p.views, p.reactions, c.handle, p.channel_msg_id
              FROM publication p JOIN draft d ON d.draft_id = p.draft_id LEFT JOIN article a ON a.article_id = d.article_id
              JOIN channel c ON c.channel_id = p.channel_id ORDER BY p.views DESC, p.published_at DESC LIMIT 5""").fetchall()
        queue = con.execute("SELECT draft_id, title, status, source, age_hours FROM v_draft_queue "
                            "ORDER BY age_hours DESC LIMIT 6").fetchall()
    bar = lambda rows, key: max([float(r[key] or 0) for r in rows] or [1]) or 1
    return render_template("index.html", kpi=kpi, days=days, day_peak=bar(days, "views"), top_sources=top_sources,
                           src_peak=bar(top_sources, "avg_views"), hours=hours, hour_peak=bar(hours, "avg_views"),
                           kinds=kinds, kind_peak=bar(kinds, "avg_views"), best=best, queue=queue, sync=sync_state())


@app.route("/posts")
def posts():
    a = {k: (request.args.get(k) or "").strip() for k in ("q", "kind", "source", "sort")}
    page = max(1, int(request.args["page"])) if (request.args.get("page") or "").isdigit() else 1
    where, params = [], []
    if a["q"]:
        where.append("(d.body ILIKE %s OR a.title ILIKE %s)"); params += [f"%{a['q']}%"] * 2
    if a["kind"]:
        where.append("d.kind = %s"); params.append(a["kind"])
    if a["source"].isdigit():
        where.append("a.source_id = CAST(%s AS integer)"); params.append(a["source"])
    order = {"views": "p.views DESC", "reactions": "p.reactions DESC"}.get(a["sort"], "p.published_at DESC")
    base = ("FROM publication p JOIN draft d ON d.draft_id = p.draft_id LEFT JOIN article a ON a.article_id = d.article_id "
            "LEFT JOIN source s ON s.source_id = a.source_id JOIN channel c ON c.channel_id = p.channel_id "
            + ("WHERE " + " AND ".join(where) if where else ""))
    with db.connect() as con:
        total = con.execute(f"SELECT count(*) AS n {base}", params).fetchone()["n"]
        rows = con.execute(f"SELECT p.publication_id, p.published_at, p.views, p.views_24h, p.reactions, p.channel_msg_id, c.handle, "
                           f"d.draft_id, d.kind, d.body, d.media_type, s.name AS source, a.url_norm {base} ORDER BY {order} LIMIT 20 OFFSET %s",
                           params + [(page - 1) * 20]).fetchall()
        sources = con.execute("SELECT source_id, name FROM source WHERE source_id IN (SELECT a.source_id FROM article a "
                              "JOIN draft d ON d.article_id = a.article_id JOIN publication p ON p.draft_id = d.draft_id) "
                              "ORDER BY name").fetchall()
    return render_template("posts.html", a=a, rows=rows, total=total, page=page, pages=max(1, -(-total // 20)),
                           sources=sources, kinds=db.schema()["draft"]["options"]["kind"])


def table_filter(tm):
    q = (request.args.get("q") or "").strip()
    conds, params = [], []
    if q:
        parts = [f"{db.ident(c['name'])}::text ILIKE %s" for c in tm["columns"] if c["base"] not in ("jsonb",)]
        conds.append("(" + " OR ".join(parts) + ")")
        params += [f"%{q}%"] * len(parts)
    active = {}
    for col, opts in tm["options"].items():
        v = request.args.get("f_" + col)
        if v and v in opts:
            conds.append(f"{db.ident(col)} = %s"); params.append(v); active[col] = v
    return ("WHERE " + " AND ".join(conds) if conds else ""), params, q, active


@app.route("/t/<t>.csv")
def table_csv(t):
    tm = table_or_404(t)
    where, params, _, _ = table_filter(tm)
    sort = request.args.get("sort") if request.args.get("sort") in colmap(tm) else (tm["pk"][0] if tm["pk"] else None)
    with db.connect() as con:
        rows = con.execute(f"SELECT * FROM {db.ident(t)} {where} " + (f"ORDER BY {db.ident(sort)}" if sort else ""), params).fetchall()
    buf = io.StringIO()
    w = csv.writer(buf)
    w.writerow([c["name"] for c in tm["columns"]])
    for r in rows:
        w.writerow([fmt(r[c["name"]]) for c in tm["columns"]])
    return Response("\ufeff" + buf.getvalue(), mimetype="text/csv; charset=utf-8",
                    headers={"Content-Disposition": f"attachment; filename={t}.csv"})


@app.route("/t/<t>")
def table_list(t):
    tm = table_or_404(t)
    cols = colmap(tm)
    sort = request.args.get("sort") if request.args.get("sort") in cols else (tm["pk"][0] if tm["pk"] else None)
    direction = "ASC" if request.args.get("dir") == "asc" else "DESC"
    page = max(1, int(request.args.get("page", 1) if (request.args.get("page") or "1").isdigit() else 1))
    where, params, q, active = table_filter(tm)
    with db.connect() as con:
        total = con.execute(f"SELECT count(*) AS n FROM {db.ident(t)} {where}", params).fetchone()["n"]
        order = f"ORDER BY {db.ident(sort)} {direction}" if sort else ""
        rows = con.execute(f"SELECT * FROM {db.ident(t)} {where} {order} LIMIT %s OFFSET %s",
                           params + [PAGE, (page - 1) * PAGE]).fetchall()
        labels = {}
        for col, (rt, rc) in tm["fks"].items():
            ids = sorted({r[col] for r in rows if r[col] is not None})
            if ids:
                lab = db.LABELS.get(rt, rc)
                res = con.execute(f"SELECT {db.ident(rc)} AS id, left({db.ident(lab)}::text, 45) AS label "
                                  f"FROM {db.ident(rt)} WHERE {db.ident(rc)} = ANY(%s)", [ids]).fetchall()
                labels[col] = {r["id"]: r["label"] for r in res}
    return render_template("table.html", t=t, tm=tm, rows=rows, total=total, page=page, pages=max(1, -(-total // PAGE)),
                           q=q, active=active, fq={"f_" + k: v for k, v in active.items()}, sort=sort, direction=direction, labels=labels, pk_of=lambda r: pk_of(r, tm))


def render_form(t, tm, values, creating, key=None, errors=None):
    with db.connect() as con:
        fields = build_form(con, tm, values, creating)
    return render_template("form.html", t=t, tm=tm, fields=fields, creating=creating, key=key)


@app.route("/t/<t>/new", methods=["GET", "POST"])
def row_new(t):
    tm = table_or_404(t)
    if request.method == "POST":
        try:
            items = collect(tm, request.form, True)
            ret = ", ".join(db.ident(c) for c in tm["pk"]) or "*"
            if items:
                sql = (f"INSERT INTO {db.ident(t)} ({', '.join(db.ident(n) for n, _, _ in items)}) "
                       f"VALUES ({', '.join(e for _, e, _ in items)}) RETURNING {ret}")
            else:
                sql = f"INSERT INTO {db.ident(t)} DEFAULT VALUES RETURNING {ret}"
            with db.connect() as con:
                con.execute(sql, [v for _, _, v in items])
            flash("Запис додано.", "ok")
            return redirect(url_for("table_list", t=t))
        except (psycopg.Error, ValueError) as e:
            flash("Не вдалося додати запис: " + err_text(e), "err")
        return render_form(t, tm, request.form.to_dict(), True)
    return render_form(t, tm, {}, True)


def fetch_row(con, t, tm, key):
    parts = split_pk(tm, key)
    cmap = colmap(tm)
    where = " AND ".join(f"{db.ident(c)} = {param(cmap[c])}" for c in tm["pk"])
    row = con.execute(f"SELECT * FROM {db.ident(t)} WHERE {where}", parts).fetchone()
    if not row:
        abort(404)
    return row, where, parts


@app.route("/t/<t>/<key>/edit", methods=["GET", "POST"])
def row_edit(t, key):
    tm = table_or_404(t)
    with db.connect() as con:
        row, where, parts = fetch_row(con, t, tm, key)
    if request.method == "POST":
        try:
            items = collect(tm, request.form, False)
            if items:
                sets = ", ".join(f"{db.ident(n)} = {e}" for n, e, _ in items)
                with db.connect() as con:
                    con.execute(f"UPDATE {db.ident(t)} SET {sets} WHERE {where}", [v for _, _, v in items] + parts)
            flash("Зміни збережено.", "ok")
            return redirect(url_for("table_list", t=t))
        except (psycopg.Error, ValueError) as e:
            flash("Не вдалося зберегти: " + err_text(e), "err")
        merged = dict(row); merged.update(request.form.to_dict())
        return render_form(t, tm, merged, False, key)
    return render_form(t, tm, row, False, key)


@app.route("/t/<t>/<key>/delete", methods=["POST"])
def row_delete(t, key):
    tm = table_or_404(t)
    try:
        with db.connect() as con:
            _, where, parts = fetch_row(con, t, tm, key)
            con.execute(f"DELETE FROM {db.ident(t)} WHERE {where}", parts)
        flash("Запис видалено.", "ok")
    except psycopg.Error as e:
        flash("Видалення неможливе: " + err_text(e), "err")
    return redirect(request.referrer or url_for("table_list", t=t))


def load_queries():
    with open(QUERIES_FILE, encoding="utf-8") as f:
        sqls = [x.strip().rstrip(";") for x in f.read().strip().split("\n\n")]
    with open(QUERIES_FILE.replace("queries.sql", "titles.json"), encoding="utf-8") as f:
        info = json.load(f)
    out = []
    for i, q in enumerate(info):
        out.append({"n": q["n"], "title": q["title"], "desc": q["desc"], "sql": sqls[i]})
    return out


@app.route("/queries")
def queries():
    return render_template("queries.html", queries=load_queries())


@app.route("/queries/<int:n>")
def query_run(n):
    q = next((x for x in load_queries() if x["n"] == n), None)
    if not q:
        abort(404)
    rows, error, ms = [], None, 0
    try:
        with db.connect() as con:
            t0 = time.perf_counter()
            rows = con.execute(q["sql"]).fetchall()
            ms = round((time.perf_counter() - t0) * 1000, 1)
    except psycopg.Error as e:
        error = err_text(e)
    return render_template("query.html", q=q, rows=rows, cols=list(rows[0].keys()) if rows else [], error=error, ms=ms)


@app.route("/search")
def search():
    a = {k: (request.args.get(k) or "").strip() for k in ("q", "source", "status", "tag", "date_from", "date_to")}
    where, params = [], []
    if a["q"]:
        where.append("a.title ILIKE %s"); params.append(f"%{a['q']}%")
    if a["source"].isdigit():
        where.append("a.source_id = CAST(%s AS integer)"); params.append(a["source"])
    if a["status"]:
        where.append("a.status = %s"); params.append(a["status"])
    if a["tag"].isdigit():
        where.append("EXISTS (SELECT 1 FROM article_tag x WHERE x.article_id = a.article_id AND x.tag_id = CAST(%s AS integer))")
        params.append(a["tag"])
    if a["date_from"]:
        where.append("a.fetched_at >= CAST(%s AS date)"); params.append(a["date_from"])
    if a["date_to"]:
        where.append("a.fetched_at < CAST(%s AS date) + 1"); params.append(a["date_to"])
    sql = ("SELECT a.article_id, a.title, s.name AS source, a.status, a.buzz, a.viral_score, a.fetched_at, "
           "(SELECT string_agg(t.name, ', ' ORDER BY t.name) FROM article_tag x JOIN tag t ON t.tag_id = x.tag_id "
           "WHERE x.article_id = a.article_id) AS tags FROM article a JOIN source s ON s.source_id = a.source_id "
           + ("WHERE " + " AND ".join(where) if where else "") + " ORDER BY a.fetched_at DESC LIMIT 100")
    error, rows = None, []
    with db.connect() as con:
        try:
            rows = con.execute(sql, params).fetchall()
        except psycopg.Error as e:
            error = err_text(e)
        sources = con.execute("SELECT source_id, name FROM source WHERE category = 'news' ORDER BY name").fetchall()
        tags = con.execute("SELECT tag_id, name FROM tag ORDER BY name").fetchall()
    return render_template("search.html", a=a, rows=rows, error=error, sources=sources, tags=tags,
                           statuses=db.schema()["article"]["options"]["status"])


@app.route("/publish", methods=["GET", "POST"])
def publish():
    with db.connect() as con:
        if request.method == "POST":
            try:
                pid = con.execute("SELECT publish_draft(CAST(%s AS bigint), CAST(%s AS integer), CAST(%s AS bigint)) AS id",
                                  [request.form["draft_id"], request.form["channel_id"], request.form["msg_id"]]).fetchone()["id"]
                flash(f"Чернетку #{request.form['draft_id']} опубліковано (публікація №{pid}). Статуси й історія оновлені у БД.", "ok")
            except psycopg.Error as e:
                flash("Публікація не вдалася: " + err_text(e), "err")
            return redirect(url_for("publish"))
        queue = con.execute("SELECT draft_id, title, status, source, age_hours, publish_at FROM v_draft_queue "
                            "ORDER BY age_hours DESC").fetchall()
        channels = con.execute("SELECT channel_id, handle FROM channel ORDER BY channel_id").fetchall()
        nxt = con.execute("SELECT COALESCE(max(channel_msg_id), 0) + 1 AS n FROM publication").fetchone()["n"]
    return render_template("publish.html", queue=queue, channels=channels, nxt=nxt)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 5000)), debug=bool(os.environ.get("FLASK_DEBUG")))
