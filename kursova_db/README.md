# База даних новинного Telegram-каналу «Батончик»

Курсова робота: «Система керування новинним контентом».

- sql/01_schema.sql – створення 8 таблиць
- sql/02_logic.sql – тригери, функції, представлення
- sql/03_seed_sources.sql – канал і джерела
- demo/04_seed_demo.sql – тестові дані
- queries/queries.sql – 16 запитів, назви в queries/titles.json
- app/ – вебзастосунок на Flask
- tests/test_rules.sql – перевірка бізнес-правил
- docs/ – ER-діаграми, словник даних, скріншоти
- batonchik/ – код Telegram-бота

```
cp .env.example .env
docker compose up -d --build
```
Сайт: http://localhost:5000

Без Docker:
```
createdb batonchik
for f in sql/*.sql; do psql -d batonchik -f "$f"; done
psql -d batonchik -f demo/04_seed_demo.sql
```
