-- Active: 1790189759050@@127.0.0.1@5432@AmazonBooks
\set ON_ERROR_STOP on
\encoding UTF8

create SCHEMA IF NOT EXISTS bronze;

create TABLE if NOT exists bronze.users(
    userId text,
    fName text,
    lName text,
    age text,
    gender text,
    occupationId TEXT,
    educationId TEXT,
    _source_file TEXT DEFAULT 'data/users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE if not exists bronze.occupations(
    occupationId text,
    name TEXT,
    _source_file TEXT DEFAULT 'data/occupations',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);
create table if not exists bronze.education_levels(
    educationId TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'data/education_levels',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);
create table if not exists bronze.ratings( 
    ISBN TEXT,
    UserID TEXT,
    rating TEXT,
    datetime TEXT,
    _source_file TEXT DEFAULT 'data/ratings',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);
create table if not exists bronze.books(
    ISBN TEXT,
    Title TEXT,
    Author TEXT,
    YEAR TEXT,
    Publisher TEXT,
    _source_file TEXT DEFAULT 'data/books',
    _loaded_at TIMESTAMPTZ DEFAULT now()

);
begin;

truncate 
    bronze.users,
    bronze.occupations,
    bronze.ratings,
    bronze.books,
    bronze.education_levels;
\copy bronze.users (UserID,fName,lName,age,gender,occupationId,educationId) from 'data/users.csv'   with (format csv, header true)
\copy bronze.books (ISBN,Title,Author,Year,Publisher) from 'data/books.csv' with (format csv, header true, encoding 'LATIN1')
\copy bronze.occupations (occupationId,name) from 'data/occupations.csv'   with (format csv, header true)
\copy bronze.ratings (ISBN,UserID,rating,datetime) from 'data/ratings.csv'   with (format csv, header true)
\copy bronze.education_levels (educationId,name) from 'data/education_levels.csv'   with (format csv, header true)
commit;