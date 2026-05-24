

-- books -> categories
ALTER TABLE books
    ADD CONSTRAINT fk_books_categories
        FOREIGN KEY (category_id)
            REFERENCES categories(category_id);

-- book_authors -> books
ALTER TABLE book_authors
    ADD CONSTRAINT fk_book_authors_books
        FOREIGN KEY (book_id)
            REFERENCES books(book_id);

-- book_authors -> authors
ALTER TABLE book_authors
    ADD CONSTRAINT fk_book_authors_authors
        FOREIGN KEY (author_id)
            REFERENCES authors(author_id);

-- borrow_records -> members
ALTER TABLE borrow_records
    ADD CONSTRAINT fk_borrow_records_members
        FOREIGN KEY (member_id)
            REFERENCES members(member_id);

-- borrow_details -> borrow_records
ALTER TABLE borrow_details
    ADD CONSTRAINT fk_borrow_details_records
        FOREIGN KEY (borrow_id)
            REFERENCES borrow_records(borrow_id);

-- borrow_details -> books
ALTER TABLE borrow_details
    ADD CONSTRAINT fk_borrow_details_books
        FOREIGN KEY (book_id)
            REFERENCES books(book_id);


-- member status
ALTER TABLE members
    ADD CONSTRAINT chk_member_status
        CHECK (status IN ('active', 'inactive'));

-- publication year
ALTER TABLE books
    ADD CONSTRAINT chk_publication_year
        CHECK (
            publiction_year >= 1900
                AND publiction_year <= EXTRACT(YEAR FROM CURRENT_DATE)
            );

-- total copies >= 0
ALTER TABLE books
    ADD CONSTRAINT chk_total_copies
        CHECK (total_copies >= 0);

-- available copies >= 0
ALTER TABLE books
    ADD CONSTRAINT chk_available_copies
        CHECK (available_copies >= 0);

-- available <= total
ALTER TABLE books
    ADD CONSTRAINT chk_available_less_than_total
        CHECK (available_copies <= total_copies);

-- quantity > 0
ALTER TABLE borrow_details
    ADD CONSTRAINT chk_quantity
        CHECK (quantity > 0);

-- due_date >= borrow_date
ALTER TABLE borrow_records
    ADD CONSTRAINT chk_due_date
        CHECK (due_date >= borrow_date);