


CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS post_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;


CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL
);

CREATE TABLE posts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    title TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'draft' CHECK( status IN ('draft', 'published')),
    views INTEGER NOT NULL DEFAULT 0 CHECK(views >= 0)


);


CREATE TABLE comments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    post_id UUID NOT NULL REFERENCES posts(id),
    body TEXT NOT NULL
);


CREATE TABLE tags(
        id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
        name TEXT NOT NULL UNIQUE
);

CREATE TABLE post_tags (
    post_id UUID NOT NULL REFERENCES posts(id),
    tag_id UUID NOT NULL REFERENCES tags(id),

    PRIMARY KEY(post_id, tag_id)
);


INSERT INTO users(name)
VALUES('Trent'), ('Steve');

INSERT INTO posts(user_id, title, status, views)
SELECT id, 'Postgresql joins', 'published', 100
FROM users 
WHERE name = 'Trent' ;

INSERT INTO posts(user_id, title, status, views)
SELECT id, 'Indexing', 'draft', 40
FROM users 
WHERE name = 'Trent' ;


INSERT INTO posts(user_id, title, status, views)
SELECT id, 'Backend APIS with Postgresql', 'published', 180
FROM users 
WHERE name = 'Steve' ;


INSERT INTO comments(post_id, body)
SELECT id, 'Very clear explanation'
FROM posts
WHERE title = 'Postgresql joins';

INSERT INTO comments(post_id, body)
SELECT id, 'Add more examples'
FROM posts
WHERE title = 'Backend APIS with Postgresql';


INSERT INTO tags (name)
VALUES ('sql'), ('backend');

-- p and t as alias to posts and tags
INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'Postgresql joins' 
AND t.name = 'sql';


INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'Indexing' 
AND t.name = 'sql';

INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'Backend APIS with Postgresql' 
AND t.name = 'backend';


SELECT 'Part of this world is wonderful' AS message