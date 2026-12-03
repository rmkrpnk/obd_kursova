import os
import re
from functools import lru_cache

import psycopg
from psycopg.rows import dict_row

DATABASE_URL = os.environ.get("DATABASE_URL", "postgresql://batonchik:batonchik@localhost:5432/batonchik")
TIMEZONE = os.environ.get("APP_TZ", "Europe/Kyiv")
IDENT = re.compile(r"^[a-z_][a-z0-9_]*$")


def connect():
    return psycopg.connect(DATABASE_URL, autocommit=True, row_factory=dict_row, options=f"-c TimeZone={TIMEZONE}")


def ident(name: str) -> str:
    if not IDENT.match(name):
        raise ValueError(f"Недопустиме ім'я: {name}")
    return '"' + name + '"'


_COLS = """
SELECT c.relname AS tbl, a.attname AS name, format_type(a.atttypid, a.atttypmod) AS type, t.typname AS base,
       a.attnotnull AS notnull, pg_get_expr(d.adbin, d.adrelid) AS col_default, a.attidentity <> '' AS is_identity,
       col_description(c.oid, a.attnum) AS comment
  FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace
  JOIN pg_attribute a ON a.attrelid = c.oid AND a.attnum > 0 AND NOT a.attisdropped
  JOIN pg_type t ON t.oid = a.atttypid
  LEFT JOIN pg_attrdef d ON d.adrelid = c.oid AND d.adnum = a.attnum
 WHERE n.nspname = 'public' AND c.relkind = 'r'
 ORDER BY c.relname, a.attnum
"""
_CONS = """
SELECT c.relname AS tbl, con.contype AS ctype, con.conname AS cname, pg_get_constraintdef(con.oid) AS def,
       (SELECT array_agg(att.attname ORDER BY k.ord) FROM unnest(con.conkey) WITH ORDINALITY k(attnum, ord)
          JOIN pg_attribute att ON att.attrelid = con.conrelid AND att.attnum = k.attnum) AS cols,
       rc.relname AS ref_table,
       (SELECT array_agg(att.attname ORDER BY k.ord) FROM unnest(con.confkey) WITH ORDINALITY k(attnum, ord)
          JOIN pg_attribute att ON att.attrelid = con.confrelid AND att.attnum = k.attnum) AS ref_cols
  FROM pg_constraint con
  JOIN pg_class c ON c.oid = con.conrelid
  LEFT JOIN pg_class rc ON rc.oid = con.confrelid
  JOIN pg_namespace n ON n.oid = c.relnamespace
 WHERE n.nspname = 'public' AND con.contype IN ('p', 'f', 'c', 'u')
"""
_TABLE_COMMENTS = """
SELECT c.relname AS tbl, obj_description(c.oid) AS comment FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace WHERE n.nspname = 'public' AND c.relkind = 'r'
"""


def check_options(definition: str):
    m = re.search(r"ANY \(+\(?ARRAY\[(.*?)\]", definition)
    return re.findall(r"'([^']*)'", m.group(1)) if m else None


@lru_cache(maxsize=1)
def schema():
    with connect() as con:
        cols = con.execute(_COLS).fetchall()
        cons = con.execute(_CONS).fetchall()
        tcom = {r["tbl"]: r["comment"] for r in con.execute(_TABLE_COMMENTS).fetchall()}
    out = {}
    for c in cols:
        t = out.setdefault(c["tbl"], {"columns": [], "pk": [], "fks": {}, "options": {}, "comment": tcom.get(c["tbl"]) or ""})
        t["columns"].append(c)
    for k in cons:
        t = out[k["tbl"]]
        if k["ctype"] == "p":
            t["pk"] = list(k["cols"])
        elif k["ctype"] == "f" and len(k["cols"]) == 1:
            t["fks"][k["cols"][0]] = (k["ref_table"], k["ref_cols"][0])
        elif k["ctype"] == "c" and k["cols"] and len(k["cols"]) == 1:
            opts = check_options(k["def"])
            if opts:
                t["options"][k["cols"][0]] = opts
    return out


LABELS = {"source": "name", "article": "title", "tag": "name", "admin_user": "name",
          "channel": "handle", "draft": "body", "publication": "channel_msg_id"}
