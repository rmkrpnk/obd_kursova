SET client_min_messages = warning;

CREATE OR REPLACE FUNCTION fn_set_updated_at() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    NEW.updated_at := now();
    RETURN NEW;
END $$;

CREATE TRIGGER trg_draft_updated_at
    BEFORE UPDATE ON draft
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

CREATE OR REPLACE FUNCTION fn_block_published_delete() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    IF OLD.status = 'published' THEN
        RAISE EXCEPTION 'Чернетку #% уже опубліковано — видаляти її не можна', OLD.draft_id
            USING ERRCODE = 'restrict_violation';
    END IF;
    RETURN OLD;
END $$;

CREATE TRIGGER trg_draft_block_delete
    BEFORE DELETE ON draft
    FOR EACH ROW EXECUTE FUNCTION fn_block_published_delete();

CREATE OR REPLACE FUNCTION fn_publication_sync() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
    v_status  VARCHAR(10);
    v_article BIGINT;
BEGIN
    SELECT status, article_id INTO v_status, v_article FROM draft WHERE draft_id = NEW.draft_id;
    IF v_status NOT IN ('draft', 'scheduled') THEN
        RAISE EXCEPTION 'Чернетку #% не можна опублікувати зі статусом «%»', NEW.draft_id, v_status;
    END IF;
    UPDATE draft SET status = 'published' WHERE draft_id = NEW.draft_id;
    IF v_article IS NOT NULL THEN
        UPDATE article SET status = 'published' WHERE article_id = v_article;
    END IF;
    RETURN NEW;
END $$;

CREATE TRIGGER trg_publication_sync
    AFTER INSERT ON publication
    FOR EACH ROW EXECUTE FUNCTION fn_publication_sync();

CREATE OR REPLACE FUNCTION publish_draft(p_draft_id BIGINT, p_channel_id INTEGER, p_msg_id BIGINT)
RETURNS BIGINT
LANGUAGE plpgsql AS $$
DECLARE
    v_pub BIGINT;
BEGIN
    PERFORM 1 FROM draft WHERE draft_id = p_draft_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Чернетку #% не знайдено', p_draft_id;
    END IF;
    INSERT INTO publication (draft_id, channel_id, channel_msg_id)
    VALUES (p_draft_id, p_channel_id, p_msg_id)
    RETURNING publication_id INTO v_pub;
    RETURN v_pub;
END $$;

CREATE OR REPLACE FUNCTION update_publication_stats(p_publication_id BIGINT, p_views INTEGER, p_reactions INTEGER)
RETURNS VOID
LANGUAGE plpgsql AS $$
BEGIN
    UPDATE publication
       SET views = p_views, reactions = p_reactions,
           views_24h = CASE WHEN views_24h IS NULL AND now() - published_at >= interval '24 hours'
                            THEN p_views ELSE views_24h END
     WHERE publication_id = p_publication_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Публікацію #% не знайдено', p_publication_id;
    END IF;
END $$;

CREATE OR REPLACE FUNCTION top_sources(p_days INTEGER DEFAULT 30, p_limit INTEGER DEFAULT 10)
RETURNS TABLE (source_name VARCHAR, posts BIGINT, avg_views NUMERIC)
LANGUAGE sql STABLE AS $$
    SELECT s.name, count(*), round(avg(p.views), 0)
      FROM publication p
      JOIN draft d   ON d.draft_id   = p.draft_id
      JOIN article a ON a.article_id = d.article_id
      JOIN source s  ON s.source_id  = a.source_id
     WHERE p.published_at >= now() - make_interval(days => p_days)
     GROUP BY s.name
     ORDER BY count(*) DESC, avg(p.views) DESC
     LIMIT p_limit
$$;

CREATE OR REPLACE VIEW v_publication_full AS
SELECT p.publication_id,
       p.published_at,
       c.handle                            AS channel,
       d.draft_id,
       d.kind,
       COALESCE(a.title, left(d.body, 80)) AS title,
       s.name                              AS source,
       s.is_ukrainian,
       p.views,
       p.views_24h,
       p.reactions
  FROM publication p
  JOIN channel c       ON c.channel_id = p.channel_id
  JOIN draft d         ON d.draft_id   = p.draft_id
  LEFT JOIN article a  ON a.article_id = d.article_id
  LEFT JOIN source s   ON s.source_id  = a.source_id;

CREATE OR REPLACE VIEW v_draft_queue AS
SELECT d.draft_id,
       d.status,
       d.kind,
       COALESCE(a.title, left(d.body, 80))                    AS title,
       s.name                                                 AS source,
       d.publish_at,
       round(extract(epoch FROM now() - d.created_at) / 3600) AS age_hours
  FROM draft d
  LEFT JOIN article a ON a.article_id = d.article_id
  LEFT JOIN source s  ON s.source_id  = a.source_id
 WHERE d.status IN ('draft', 'scheduled');

CREATE OR REPLACE VIEW v_source_stats AS
SELECT s.source_id,
       s.name,
       s.kind,
       s.rating,
       s.is_active,
       count(a.article_id)                                  AS articles,
       count(a.article_id) FILTER (WHERE a.status = 'published') AS published,
       max(a.fetched_at)                                    AS last_article_at
  FROM source s
  LEFT JOIN article a ON a.source_id = s.source_id
 GROUP BY s.source_id, s.name, s.kind, s.rating, s.is_active;
