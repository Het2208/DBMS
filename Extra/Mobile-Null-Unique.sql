DROP TABLE IF EXISTS mobile1_detail;

CREATE TABLE mobile1_detail (
    mobile BIGINT NULL
);

-- Now add filtered unique index (ignores NULL values)
CREATE UNIQUE INDEX UQ_mobile_detail_mobile
ON mobile1_detail(mobile)
WHERE mobile IS NOT NULL;

INSERT INTO mobile1_detail VALUES (NULL);      
INSERT INTO mobile1_detail VALUES (NULL);        
INSERT INTO mobile1_detail VALUES (9876543211);  
INSERT INTO mobile1_detail VALUES (9876543211);  
INSERT INTO mobile1_detail VALUES (9876543210);  
INSERT INTO mobile1_detail VALUES (NULL);      
INSERT INTO mobile1_detail VALUES (NULL);  

select * from mobile1_detail
