-- Experiment 12: library_lab test file (first upload)
USE library_lab;

SET @bid = 1;
SELECT title, price, stock INTO @title, @price, @stock
FROM books
WHERE book_id = @bid;
SELECT @bid AS book_id, @title AS title, @price AS price, @stock AS stock;

CALL e12_book_lookup(1);
CALL e12_book_lookup(999);
CALL e12_book_totals();

-- Revision: the totals were checked with COUNT and SUM (8 titles, 38 copies).
SELECT COUNT(*) AS titles, SUM(stock) AS total_copies FROM books;

-- Checked the results in Workbench.
