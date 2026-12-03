\set ON_ERROR_STOP off
SET client_min_messages = warning;
CREATE OR REPLACE FUNCTION _expect_fail(label TEXT, stmt TEXT) RETURNS VOID LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        EXECUTE stmt;
        RAISE NOTICE 'FAIL  %: помилки не було', label;
    EXCEPTION WHEN OTHERS THEN
        RAISE NOTICE 'PASS  %  [%]', label, split_part(SQLERRM, E'\n', 1);
    END;
END $$;
SET client_min_messages = notice;

BEGIN;
SELECT _expect_fail('унікальний url_norm', $$INSERT INTO article(source_id,url_norm,title) SELECT source_id,(SELECT url_norm FROM article LIMIT 1),'x' FROM source LIMIT 1$$);
SELECT _expect_fail('рейтинг джерела > 10', $$INSERT INTO source(code,name,url,rating) VALUES ('bad1','x','http://x',11)$$);
SELECT _expect_fail('недопустимий тип джерела', $$INSERT INTO source(code,name,url,kind) VALUES ('bad3','x','http://x','fax')$$);
SELECT _expect_fail('код джерела: великі літери', $$INSERT INTO source(code,name,url) VALUES ('BadCode','x','http://x')$$);
SELECT _expect_fail('другий власник каналу', $$INSERT INTO admin_user(telegram_id,name,role) VALUES (100000009,'x','owner')$$);
SELECT _expect_fail('scheduled без publish_at', $$INSERT INTO draft(body,status) VALUES ('текст','scheduled')$$);
SELECT _expect_fail('порожній текст чернетки', $$INSERT INTO draft(body) VALUES ('   ')$$);
SELECT _expect_fail('неіснуючий статус', $$INSERT INTO draft(body,status) VALUES ('текст','nope')$$);
SELECT _expect_fail('FK: джерело не існує', $$INSERT INTO article(source_id,url_norm,title) VALUES (999999,'u','t')$$);
SELECT _expect_fail('тип медіа без адреси', $$INSERT INTO draft(body,media_type) VALUES ('текст','photo')$$);
SELECT _expect_fail('адреса медіа без типу', $$INSERT INTO draft(body,media_url) VALUES ('текст','http://x/a.jpg')$$);
SELECT _expect_fail('видалення джерела зі статтями (RESTRICT)', $$DELETE FROM source WHERE source_id = (SELECT source_id FROM article LIMIT 1)$$);
SELECT _expect_fail('видалення опублікованої чернетки', $$DELETE FROM draft WHERE status='published'$$);
SELECT _expect_fail('друга публікація тієї ж чернетки', $$INSERT INTO publication(draft_id,channel_id,channel_msg_id) SELECT draft_id,1,999999 FROM publication LIMIT 1$$);
SELECT _expect_fail('повторний msg_id у каналі', $$INSERT INTO publication(draft_id,channel_id,channel_msg_id) SELECT (SELECT draft_id FROM draft WHERE status='draft' LIMIT 1),1,(SELECT channel_msg_id FROM publication LIMIT 1)$$);
SELECT _expect_fail('друга публікація опублікованої чернетки', $$SELECT publish_draft((SELECT draft_id FROM draft WHERE status='published' LIMIT 1),1,777777)$$);
SELECT _expect_fail('публікація видаленої чернетки (тригер)', $$SELECT publish_draft((SELECT draft_id FROM draft WHERE status='deleted' LIMIT 1),1,777778)$$);
ROLLBACK;

BEGIN;
DO $$
DECLARE d BIGINT; a BIGINT; p BIGINT; st1 TEXT; st2 TEXT; n INT;
BEGIN
    SELECT draft_id, article_id INTO d, a FROM draft WHERE status='draft' AND article_id IS NOT NULL LIMIT 1;
    p := publish_draft(d, 1, 888888);
    SELECT status INTO st1 FROM draft WHERE draft_id = d;
    SELECT status INTO st2 FROM article WHERE article_id = a;
    RAISE NOTICE '%  publish_draft + тригер: draft=% article=% publication=%',
        CASE WHEN st1='published' AND st2='published' THEN 'PASS' ELSE 'FAIL' END, st1, st2, p;
    PERFORM update_publication_stats(p, 1234, 56);
    SELECT views INTO n FROM publication WHERE publication_id = p;
    RAISE NOTICE '%  update_publication_stats: views=%', CASE WHEN n=1234 THEN 'PASS' ELSE 'FAIL' END, n;
    PERFORM pg_sleep(0.05);
    UPDATE draft SET is_edited = TRUE WHERE draft_id = d;
    RAISE NOTICE '%  updated_at оновлено тригером', CASE WHEN (SELECT updated_at FROM draft WHERE draft_id=d) > (SELECT created_at FROM draft WHERE draft_id=d) THEN 'PASS' ELSE 'FAIL' END;
END $$;
ROLLBACK;
DROP FUNCTION _expect_fail(TEXT, TEXT);
