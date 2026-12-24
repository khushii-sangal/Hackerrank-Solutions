/*
Enter your query here.

SELECT
CASE 
WHEN  A+B<=C OR B+C<=A OR A+C<=B THEN "NOT A TRIANGLE"
WHEN A=B AND B=C THEN "EQUILATERAL"
WHEN A=B OR A=C OR B=C THEN "ISOSCELES"
ELSE
"SCALENE"
END
FROM TRIANGLES; 
*/
SELECT 
    CASE
        WHEN A + B <= C OR A + C <= B OR B + C <= A THEN 'Not A Triangle'
        WHEN A = B AND B = C THEN 'Equilateral'
        WHEN A = B OR B = C OR A = C THEN 'Isosceles'
        ELSE 'Scalene'
    END
FROM TRIANGLES;
