/*
Definitions of a loan_media procedure, and a return_media procedure.

Currently there is no input checking, so a call to return a piece of media that does not exist appears not to break.

*/

DROP PROCEDURE IF EXISTS loan_media;
CREATE PROCEDURE loan_media(id_media INTEGER, id_user INTEGER) AS $$
    /* Mark the media as loaned */
    UPDATE media
        SET loaned = TRUE
        WHERE id = id_media;
    
    /* Create a loan instance that connects the media and the user */
    INSERT INTO loans (user_id, media_id, loandate, duedate)
        VALUES (
            id_user,
            id_media,
            CURRENT_DATE,
            CURRENT_DATE + 7);
$$ LANGUAGE SQL;

/* CALL loan(1,1); */


DROP PROCEDURE IF EXISTS return_media;
CREATE PROCEDURE return_media(id_media INTEGER) AS $$
    /* Mark the media as NOT loaned */
    UPDATE media
        SET loaned = FALSE
        WHERE id = id_media;

    /* Update the loan instance to be resolved */
    UPDATE loans
        SET resolved = TRUE
        WHERE media_id = id_media AND resolved = FALSE;
$$ LANGUAGE SQL;

/* CALL return_media(1) */
