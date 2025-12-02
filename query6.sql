-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used:
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)


-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_update_person_homeworld;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_update_person_homeworld(
    IN person_id INT,
    IN myworld VARCHAR(255)
)
BEGIN
    DECLARE world_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Update error!' AS result;
        ROLLBACK;
    END;

    proc_block: BEGIN

        START TRANSACTION;

        -- CASE 1: NULL → remove homeworld
        IF myworld IS NULL THEN
            UPDATE bsg_people SET homeworld = NULL WHERE id = person_id;

        ELSE
            -- CASE 2: numeric planet ID
            IF myworld REGEXP '^[0-9]+$' THEN
                SET world_id = CAST(myworld AS UNSIGNED);

                IF (SELECT COUNT(*) FROM bsg_planets WHERE id = world_id) = 0 THEN
                    ROLLBACK;
                    LEAVE proc_block;
                END IF;

                UPDATE bsg_people 
                SET homeworld = world_id 
                WHERE id = person_id;

            ELSE
                -- CASE 3: planet name → get ID
                SELECT id INTO world_id 
                FROM bsg_planets 
                WHERE name = myworld
                LIMIT 1;

                IF world_id IS NULL THEN
                    ROLLBACK;
                    LEAVE proc_block;
                END IF;

                UPDATE bsg_people 
                SET homeworld = world_id 
                WHERE id = person_id;

            END IF;
        END IF;

        -- Return updated row
        SELECT 
            p.fname,
            p.lname,
            CASE WHEN p.age IS NULL THEN 'NULL' ELSE CAST(p.age AS CHAR) END AS age,
            CASE WHEN pl.name IS NULL THEN 'NULL' ELSE pl.name END AS homeworld
        FROM bsg_people p
        LEFT JOIN bsg_planets pl ON p.homeworld = pl.id
        WHERE p.id = person_id;

        COMMIT;

    END proc_block;

END //
-- ------- Do not alter query code below this line -----------
DELIMITER ;

