/*
Script that re-creates the database tables.

All tables are DROPPED, CREATED, and FILLED.

PLEASE BE SURE! THIS IS DESTRUCTIVE!

*/


DROP TABLE IF EXISTS media CASCADE;
CREATE TABLE media (
  id integer PRIMARY KEY,
  isbn text UNIQUE NOT NULL,
  title text NOT NULL,
  author_id integer NOT NULL,
  publisher_id integer,
  location_id integer,
  pages integer,
  language text,
  subjects text[],
  loaned boolean DEFAULT FALSE
);

DROP TABLE IF EXISTS authors;
CREATE TABLE authors (
  id integer PRIMARY KEY,
  firstname text NOT NULL,
  lastname text NOT NULL,
  gender text NOT NULL,
  birthdate DATE,
  deathdate DATE
);

DROP TABLE IF EXISTS publishers;
CREATE TABLE publishers (
  id integer PRIMARY KEY,
  name text NOT NULL,
  codename text UNIQUE
);

DROP TABLE IF EXISTS loans;
CREATE TABLE loans (
  id SERIAL PRIMARY KEY,
  media_id INTEGER NOT NULL,
  user_id INTEGER NOT NULl,
  loandate DATE NOT NULL,
  duedate DATE NOT NULL,
  resolved BOOLEAN NOT NULL DEFAULT FALSE
);


DROP TABLE IF EXISTS users;
CREATE TABLE users (
  id INTEGER PRIMARY KEY,
  firstname TEXT NOT NULL,
  lastname TEXT NOT NULL,
  phonenumber TEXT,
  email TEXT,
  usersince DATE,
  banned BOOLEAN NOT NULL DEFAULT FALSE,

  /* Ensure that a user has either a phonenumber or email for contact purposes */
  CHECK (phonenumber IS NOT NULL OR email IS NOT NULL)
);



