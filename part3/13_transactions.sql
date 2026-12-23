

-- multiple sql statements run as one safe unit

-- placing an order
-- reduce the stock of that order
-- creating payment records
-- transferring money
-- creating user records with related profile data

BEGIN;

UPDATE posts
SET status = 'published'
WHERE title = 'Indexing'
AND status = 'draft';

UPDATE posts
SET views = views + 50
WHERE title = 'Indexing';

SELECT title, status, views FROM posts WHERE title = 'Indexing';

COMMIT;
