-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used:
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)


-- Leave the following query code untouched
DROP VIEW  IF EXISTS v_cert_people;

-- ------- Write your code below this line -----------
CREATE VIEW v_cert_people AS
SELECT 
    c.title,
    p.fname,
    p.lname,
    pl.name AS planet_name
FROM 
    bsg_cert_people cp
JOIN 
    bsg_cert c ON cp.cid = c.id
JOIN 
    bsg_people p ON cp.pid = p.id
LEFT JOIN 
    bsg_planets pl ON p.homeworld = pl.id
ORDER BY 
    c.title, p.lname, p.fname;


