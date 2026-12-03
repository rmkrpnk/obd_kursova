SELECT s.name AS "Джерело", count(*) AS "Постів", round(avg(p.views)) AS "Сер. перегляди"
  FROM publication p
  JOIN draft d   ON d.draft_id   = p.draft_id
  JOIN article a ON a.article_id = d.article_id
  JOIN source s  ON s.source_id  = a.source_id
 GROUP BY s.name
 ORDER BY count(*) DESC, avg(p.views) DESC
 LIMIT 10;

SELECT t.name AS "Тег", t.tag_type AS "Тип", count(*) AS "Постів", round(avg(p.views)) AS "Сер. перегляди"
  FROM tag t
  JOIN article_tag at ON at.tag_id = t.tag_id
  JOIN draft d        ON d.article_id = at.article_id
  JOIN publication p  ON p.draft_id = d.draft_id
 GROUP BY t.tag_id, t.name, t.tag_type
HAVING count(*) >= 5
 ORDER BY avg(p.views) DESC
 LIMIT 15;

SELECT draft_id AS "№", status AS "Статус", title AS "Заголовок", source AS "Джерело",
       age_hours AS "Вік, год", publish_at AS "Публікація о"
  FROM v_draft_queue
 ORDER BY age_hours DESC;

SELECT s.name AS "Джерело", s.kind AS "Тип", s.rating AS "Рейтинг"
  FROM source s
 WHERE s.is_active
   AND s.category = 'news'
   AND NOT EXISTS (SELECT 1 FROM article a
                    WHERE a.source_id = s.source_id
                      AND a.fetched_at >= (SELECT max(fetched_at) FROM article) - interval '7 days')
 ORDER BY s.rating DESC;

WITH per_day AS (
    SELECT (published_at AT TIME ZONE 'Europe/Kyiv')::date AS day, count(*) AS posts, sum(views) AS views
      FROM publication
     GROUP BY 1
)
SELECT day AS "День", posts AS "Постів", views AS "Перегляди",
       round(avg(posts) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 1) AS "Сер. постів (7 днів)"
  FROM per_day
 ORDER BY day DESC
 LIMIT 15;

SELECT date_trunc('week', p.published_at)::date AS "Тиждень",
       count(*) AS "Усього постів",
       count(*) FILTER (WHERE s.is_ukrainian) AS "З українських джерел",
       round(100.0 * count(*) FILTER (WHERE s.is_ukrainian) / count(*), 1) AS "Частка, %"
  FROM publication p
  JOIN draft d   ON d.draft_id = p.draft_id
  JOIN article a ON a.article_id = d.article_id
  JOIN source s  ON s.source_id = a.source_id
 GROUP BY 1
 ORDER BY 1 DESC;

SELECT "Джерело", "Заголовок", "Перегляди"
  FROM (SELECT s.name AS "Джерело", a.title AS "Заголовок", p.views AS "Перегляди",
               row_number() OVER (PARTITION BY s.source_id ORDER BY p.views DESC) AS rn
          FROM publication p
          JOIN draft d   ON d.draft_id = p.draft_id
          JOIN article a ON a.article_id = d.article_id
          JOIN source s  ON s.source_id = a.source_id) x
 WHERE rn = 1
 ORDER BY "Перегляди" DESC
 LIMIT 10;

SELECT s.name AS "Джерело", s.kind AS "Тип", count(*) AS "Новин",
       count(*) FILTER (WHERE a.status = 'rejected') AS "Відхилено",
       round(100.0 * count(*) FILTER (WHERE a.status = 'rejected') / count(*), 1) AS "Частка відхилених, %"
  FROM article a
  JOIN source s ON s.source_id = a.source_id
 GROUP BY s.source_id, s.name, s.kind
HAVING count(*) >= 5
 ORDER BY 5 DESC, 3 DESC
 LIMIT 12;

SELECT a.article_id AS "№", a.title AS "Заголовок", s.name AS "Джерело", a.buzz AS "Джерел", a.viral_score AS "Оцінка", a.status AS "Статус"
  FROM article a
  JOIN source s ON s.source_id = a.source_id
 WHERE a.buzz >= 3 AND a.status IN ('seen', 'selected')
 ORDER BY a.buzz DESC, a.viral_score DESC, a.fetched_at DESC
 LIMIT 15;

SELECT t1.name AS "Тег 1", t2.name AS "Тег 2", count(*) AS "Разом у новинах"
  FROM article_tag a1
  JOIN article_tag a2 ON a2.article_id = a1.article_id AND a2.tag_id > a1.tag_id
  JOIN tag t1 ON t1.tag_id = a1.tag_id
  JOIN tag t2 ON t2.tag_id = a2.tag_id
 GROUP BY t1.name, t2.name
 ORDER BY count(*) DESC, 1, 2
 LIMIT 12;

SELECT extract(hour FROM p.published_at AT TIME ZONE 'Europe/Kyiv')::int AS "Година",
       count(*) AS "Постів",
       round(avg(p.views)) AS "Сер. перегляди",
       round(avg(p.reactions), 1) AS "Сер. реакції"
  FROM publication p
 GROUP BY 1
 ORDER BY avg(p.views) DESC;

SELECT published_at AS "Опубліковано", title AS "Заголовок", views AS "Перегляди",
       round(views - (SELECT avg(views) FROM publication)) AS "Вище середнього на"
  FROM v_publication_full
 WHERE views > (SELECT avg(views) FROM publication) * 1.5
 ORDER BY views DESC
 LIMIT 12;

SELECT to_char(date_trunc('month', p.published_at), 'YYYY-MM') AS "Місяць",
       d.kind AS "Вид посту",
       count(*) AS "Постів",
       round(avg(extract(epoch FROM p.published_at - d.created_at) / 60)) AS "Сер. хвилин до публікації",
       round(max(extract(epoch FROM p.published_at - d.created_at) / 60)) AS "Макс. хвилин"
  FROM publication p
  JOIN draft d ON d.draft_id = p.draft_id
 GROUP BY 1, 2
 ORDER BY 1, 2;

SELECT a.article_id AS "№", a.title AS "Заголовок", s.name AS "Джерело", a.status AS "Статус", a.fetched_at AS "Знайдено"
  FROM article a
  JOIN source s ON s.source_id = a.source_id
 WHERE to_tsvector('simple', a.title) @@ plainto_tsquery('simple', 'GTA')
 ORDER BY a.fetched_at DESC
 LIMIT 15;

SELECT * FROM top_sources(60, 8);

SELECT 'Новини' AS "Сутність", status AS "Статус", count(*) AS "Кількість" FROM article GROUP BY status
UNION ALL
SELECT 'Чернетки', status, count(*) FROM draft GROUP BY status
ORDER BY 1, 3 DESC;
