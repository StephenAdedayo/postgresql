
DROP TABLE IF EXISTS basics.students;

CREATE TABLE basics.students(

--   create an auto incrementing integer

-- TEXT - replaces string data
-- NOT NULL - this field is required
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  age INTEGER CHECK (age >= 18),
--   TIMESTAMP - stores date and time format
--  DEFAULT - no value given, stores by default
  created_at TIMESTAMP DEFAULT NOW()

);


INSERT INTO basics.students (name, email, age)
VALUES
('Steve', 'steve@gmail.com', '20'),
('Trent', 'trent@gmail.com', '25')