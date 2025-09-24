/*

This script creates a view 'loan_view' that shows
some relevant information about the currently non-resolved loans.

*/

DROP VIEW IF EXISTS loan_view;
CREATE VIEW loan_view AS
    SELECT loans.id, media.title, CONCAT(users.firstname, ' ', users.lastname), loandate, duedate, resolved
    FROM loans
    JOIN media ON loans.media_id = media.id
    JOIN users ON loans.user_id = users.id

    WHERE resolved = FALSE;

SELECT * FROM loan_view;