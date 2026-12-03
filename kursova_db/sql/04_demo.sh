#!/bin/bash
set -e
if [ "${LOAD_DEMO:-1}" = "1" ]; then
  echo ">> LOAD_DEMO=1: завантажую демонстраційні дані"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" -f /demo/04_seed_demo.sql
else
  echo ">> LOAD_DEMO=0: демонстраційні дані пропущено"
fi
