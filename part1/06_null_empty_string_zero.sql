

-- null - unknown/missing values
-- empty_string - known string val but contains no characters
-- zero - actual numeric value of 0

DROP TABLE IF EXISTS basics.value_examples;

CREATE TABLE basics.value_examples(

    id SERIAL PRIMARY KEY,
    nickname TEXT,
    bio TEXT,
    score INTEGER
);

INSERT INTO basics.value_examples(nickname, bio, score)
VALUES
(null, 'learning', 10),
('', 'active', 20),
('dave', '', 0),
('suga', null, null);

-- SELECT * FROM basics.value_examples;

-- SELECT * FROM basics.value_examples
-- WHERE nickname IS null

-- SELECT * FROM basics.value_examples WHERE nickname = '' 

SELECT * FROM basics.value_examples WHERE score = 0;



SELECT * FROM basics.value_examples
WHERE nickname IS NOT null