CREATE TABLE members (
    member_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    date_of_birth DATE,
    address TEXT,
    status VARCHAR(10) DEFAULT 'active',
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE categories(
    category_id SERIAL PRIMARY KEY ,
    category_name VARCHAR(100) UNIQUE NOT NULL ,
    description TEXT
);

CREATE TABLE authors(
    author_id SERIAL PRIMARY KEY ,
    author_name VARCHAR(100) NOT NULL ,
    biography TEXT
);

CREATE TABLE books(
    book_id SERIAL PRIMARY KEY ,
    isbn VARCHAR(20) UNIQUE NOT NULL ,
    title VARCHAR(255) NOT NULL ,
    publiction_year INT,
    publisher VARCHAR(150),
    total_copies INT DEFAULT 0,
    available_copies INT DEFAULT 0 ,
    category_id INT
);


CREATE TABLE book_authors (
    book_id INTEGER,
    author_id INTEGER,
    PRIMARY KEY(book_id, author_id)
);


CREATE TABLE borrow_records (
    borrow_id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL,
    borrow_date DATE DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    return_date DATE
);


CREATE TABLE borrow_details (
    borrow_detail_id SERIAL PRIMARY KEY,
    borrow_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    quantity INTEGER DEFAULT 1
);