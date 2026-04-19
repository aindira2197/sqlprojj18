CREATE TABLE sh8 (id INT, name VARCHAR(50));
CREATE TABLE pr8 (id INT, shop_id INT);

INSERT INTO sh8 VALUES (1,'S1'),(2,'S2');
INSERT INTO pr8 VALUES (1,1),(2,1),(3,1),(4,2);

SELECT sh.name, COUNT(pr.id)
FROM sh8 sh
JOIN pr8 pr ON sh.id = pr.shop_id
GROUP BY sh.name
HAVING COUNT(pr.id) > 2;
