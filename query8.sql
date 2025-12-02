-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used:
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)


-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_update_cert_count_totals;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_update_cert_count_totals()
BEGIN
    -- Update the cert_total column with the count of people holding each certificate
    UPDATE bsg_cert c
    LEFT JOIN (
        SELECT cid, COUNT(*) AS total
        FROM bsg_cert_people
        GROUP BY cid
    ) x ON c.id = x.cid
    SET c.cert_total = COALESCE(x.total, 0);
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;

