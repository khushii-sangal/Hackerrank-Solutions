# SQLPBP15 - Rating 840

![Difficulty](https://img.shields.io/badge/Difficulty-Easy-green)

## Problem

### Locate People
### Task
- Write a query to retrieve the `department_name` and `location` of departments located in a city that starts with 'S'.

Table name: **`departments`** 

department_id	department_name	location
1	Human Resources	New York
2	Research and Development	San Francisco
3	Sales	Los Angeles
4	Marketing	New York
5	Customer Support	Boston
6	Finance	Austin
7	IT Support	Seattle
8	Product Management	San Francisco
9	Quality Assurance	Los Angeles
10	Legal	Boston
### Expected column
- department_name
- location

## Solution

**Language:** SQL  
**Runtime:** 0.00 s  
**Memory:** N/A  
**Submitted:** 2027-01-01T17:41:22.041Z  

```sql
-- your code goes here
SELECT DEPARTMENT_NAME ,LOCATION FROM DEPARTMENTS WHERE LOCATION LIKE 'S%';
```

---

[View on CodeChef](https://www.codechef.com/problems/SQLPBP15)