SELECT current_database(); -- to select the database list in the server

-- select the table namce from the data base, which i created

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


---CREATE A TABLES TEAMS & PLAYERS

CREATE TABLE teams (
    id INT PRIMARY KEY,
    team VARCHAR (100) NOT NULL,
    city VARCHAR (100) NOT NULL
);

CREATE  TABLE PLAYERS (
id INT PRIMARY KEY,
team_id INT REFERENCES teams (id),
player VARCHAR(100) NOT NULL,
role VARCHAR(100) NOT NULL,
salary BIGINT
);


---INSERT THE 
INSERT INTO teams (id, team, city)
VALUES
    (1, 'Lions', 'Rome'),
    (2, 'Owls', 'Oslo'),
    (3, 'Bears', 'Bern'),
    (4, 'Sharks', 'Lima');
INSERT INTO players (id, team_id, player, role, salary)
VALUES
    (1, 1, 'Ava', 'Guard',50000),
    (2, 1, 'Noah', 'Wing',60000),
    (3, 2, 'Emma', 'Back',NULL),
    (4, NULL, 'Liam', 'Guard',0),
    (5, NULL, 'Mia', 'Wing',-20000);


---SELECT
SELECT * FROM  teams;
SELECT * FROM players;


---COLUMN ALIASES

SELECT player as name_oftheplayers FROM PLAYERS;

----WHERE
SELECT 
    PLAYER 
FROM 
    PLAYERS
WHERE SALARY <= 5000; 

---ORDER BY
SELECT 
    team_id,
    player 
FROM 
    PLAYERS
WHERE SALARY <= 5000
ORDER BY team_id; 

SELECT * FROM teams,players;

select * from players;

--select statement
SELECT 
    player,
    role,
    salary
FROM PLAYERS
WHERE salary = NULL;

--WHERE CLAUSE, order by, group by

SELECT
    role,
    STRING_AGG(player, ', ') AS players,
    COUNT(*) AS total_players
FROM players
WHERE salary IS NULL
GROUP BY role
ORDER BY role ASC;

-- JOIN is used to combine rows from two or more tables
-- based on a relationship between their columns.

SELECT * FROM teams,players;

--INNER JOINS
SELECT
    t1.id,team,city,
    p1.id,player,role
FROM
    teams t1
INNER JOIN players p1
    ON t1.id = p1.team_id
    ORDER by role;

--left joins is used to retrivel the left table values as compared with  right table values
SELECT
    t1.id AS team_id,
    team,
    city,
    p1.id AS player_id,
    player,
    role
FROM
    teams t1
LEFT JOIN players p1
   ON t1.id = p1.team_id
   order by t1.id;

RIGHT JOIN: Retrieves all records from the right-side table and matching records from the left-side table.

--Unmatched left-side columns return NULL.

SELECT  
    t1.id as teams_id,
    t1.city,
    p1.team_id as playersid,
    p1.player,
    p1.salary, 
    p1.role
FROM teams t1
LEFT JOIN players p1
ON  t1.id = p1.team_id
WHERE p1.salary IS NULL
ORDER BY city;


--full join is used to returns the rows from the both tables ,when the ummatched rows in table
--FULL OUTER JOIN returns:
--1. All matching rows from both tables.
--2. Unmatched rows from the left table.
--3. Unmatched rows from the right table.
--4. Missing values from the opposite table are represented as NULL

SELECT  
    t1.id as teams_id,
    t1.city,
    p1.team_id as players_id,
    p1.player,
    p1.salary, 
    p1.role
FROM teams t1
FULL  JOIN players p1
ON  t1.id = p1.team_id
WHERE p1.salary IS NULL AND t1.id IS NULL or p1.team_id is NULL ;

SELECT current_database();


SELECT * FROM players,teams order by role;



SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


SELECT COUNT(*) AS TOTAL_COUNT_OF_TXNS FROM transactions WHERE status = 'SUCCESS';


SELECT * FROM transactions,players,teams; --- fetch the recods from the 3 tables

-----SELF JOIN USING transactions table
-----transaction_id  as table1 of txn
-----Account_id as table2 of acc_id find the acc

SELECT
    txn.TRANSACTION_id, 
    txn.TRANSACTION_date,
    txn.status,
    txn.amount,
    txn.account_id,

    acc.TRANSACTION_id as another_txn_id,
    acc.amount as another_txn_amount,
    acc.status as another_status,
    acc.account_id as another_account_id
    
    FROM transactions txn
    INNER JOIN transactions acc 
    on txn.account_id = acc.account_id
    AND txn.transaction_id < acc.transaction_id
    AND TXN.amount > ACC.amount
    AND txn.status = acc.status;

---Full outer join
--- IT IS USED TO COMBINE THE TWO  TABLES AND RETRIVING THE RECORDS FROM THE TABLES WEATHER THE TABLE RECORDS ARE MATCHING OR NOT


SELECT * FROM TEAMS,PLAYERS;

SELECT
    t1.team,
    t1.city,
    COUNT(t2.player) AS players_count,
    t2.role,
    t2.salary
FROM teams t1
FULL OUTER JOIN players t2
    ON t1.id = t2.team_id
GROUP BY
    t1.team,
    t1.city,
    t2.role,
    t2.salary
ORDER BY players_count;

A CROSS JOIN combines every row from the first table with every row from the second table, without requiring a join condition.
Performance impact
Your understanding is correct:
- It can significantly increase the result set.
- It can consume more memory and processing resources.
- It can cause performance issues when used unnecessarily on large tables.

DROP A TABLE
DROP TABLE IF EXISTS T1,T2;

CREATE TABLE tt1 (
    label CHAR(10) PRIMARY KEY
);

INSERT INTO tt1 (label)
VALUES
    ('A'),
    ('B');


CREATE TABLE tt2 (
    id INT PRIMARY KEY
);

INSERT INTO tt2 (id)
VALUES
    (1),
    (2);




SELECT * FROM TT2;

SELECT 
*
FROM TT1 
CROSS JOIN TT2;


----PostgreSQL evaluates the GROUP BY clause after the FROM and WHERE clauses and before the HAVING, SELECT, DISTINCT, ORDER BY and LIMIT clauses.
--FROM
--WHERE
--GROUP BY
--HAVING
--SELECT
--DISTINCT
--ORDER BY 
--LIMIT

SELECT * FROM TT1;
SELECT * FROM TT2;
SELECT * FROM tt1 CROSS JOIN TT2;


SELECT * FROM transactions;


SELECT
    transaction_date,
    amount, 
    transaction_type
from transactions
WHERE status = 'success'
order BY transaction_type;


--ORDER BY transaction_type;