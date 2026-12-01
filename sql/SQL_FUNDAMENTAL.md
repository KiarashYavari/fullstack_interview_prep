🚀 Let's start our **SQL Interview Preparation**, focusing on the SQL skills most frequently tested in Python Backend and Full-Stack Engineer interviews.

We'll follow your preferred learning approach:

1. **Brief explanation:** I'll introduce a concept with simple examples.
2. **Hands-on practice:** You'll solve SQL problems, starting easy and gradually increasing in difficulty.
3. **Code review:** I'll review your solution, identify mistakes, and explain improvements.
4. **Interview feedback:** We'll discuss correctness, performance, and alternative approaches.
5. **Progression:** Once you're comfortable, we'll move to the next concept.

**Important:** I won't reveal solutions unless you request them or we've finished reviewing your attempt.

# 🟢 SQL — Lesson 1: SELECT, WHERE, ORDER BY, LIMIT

### Our SQL roadmap

| # | Topic | Difficulty |
|---|---|---|
| 01 | SELECT, WHERE, ORDER BY, LIMIT | 🟢 Easy |
| 02 | Aggregate Functions (COUNT, SUM, AVG) | 🟢 Easy |
| 03 | GROUP BY and HAVING | 🟡 Medium |
| 04 | INNER JOIN, LEFT JOIN, RIGHT JOIN | 🟡 Medium |
| 05 | Multiple JOINs and Aggregations | 🟡 Medium |
| 06 | Subqueries and CTEs | 🟡 Medium |
| 07 | Window Functions (ROW_NUMBER, RANK) | 🔴 Hard |
| 08 | Indexes and Query Optimization | 🔴 Hard |
| 09 | Transactions and ACID Properties | 🔴 Hard |
| 10 | Real Backend SQL Interview Challenges | 🔴 Hard |

We'll use **PostgreSQL syntax**, since it's particularly relevant to Python backend development.

---

# 📘 Part 1 — Quick Explanation

Imagine we have a database table named `employees`.

| id | name | department | salary | age |
|---|---|---|---|---|
| 1 | Alice | Engineering | 120000 | 28 |
| 2 | Bob | Sales | 75000 | 32 |
| 3 | Charlie | Engineering | 95000 | 25 |
| 4 | David | Marketing | 85000 | 35 |
| 5 | Emma | Engineering | 135000 | 30 |
| 6 | Frank | Sales | 65000 | 24 |

### 1. SELECT — Retrieve columns

```sql
SELECT name, salary
FROM employees;
```

Returns the name and salary of every employee.

### 2. WHERE — Filter rows

```sql
SELECT *
FROM employees
WHERE salary > 90000;
```

Returns employees earning more than $90,000.

Common operators:

- `=`, `!=`, `>`, `<`, `>=`, `<=`
- `AND`, `OR`, `NOT`
- `IN`, `BETWEEN`, `LIKE`
- `IS NULL`, `IS NOT NULL`

### 3. ORDER BY — Sort results

```sql
SELECT name, salary
FROM employees
ORDER BY salary DESC;
```

`ASC` means ascending (default).

`DESC` means descending.

### 4. LIMIT — Restrict results

```sql
SELECT name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;
```

Returns the three highest-paid employees.

### 5. Combining everything

```sql
SELECT name, salary
FROM employees
WHERE department = 'Engineering'
ORDER BY salary DESC
LIMIT 2;
```

**Result:**

| name | salary |
|---|---|
| Emma | 135000 |
| Alice | 120000 |

That's the foundation!

---

# 💻 Part 2 — Your First SQL Interview Challenge

**Difficulty:** 🟢 Easy  
**Topic:** SELECT + WHERE + ORDER BY

### Question 1: Employee Salary Filter

You're working on an HR management application built with FastAPI and PostgreSQL.

Your application stores employee information in the following table:

**Table: `employees`**

| id | name | department | salary | age |
|---|---|---|---|---|
| 1 | Alice | Engineering | 120000 | 28 |
| 2 | Bob | Sales | 75000 | 32 |
| 3 | Charlie | Engineering | 95000 | 25 |
| 4 | David | Marketing | 85000 | 35 |
| 5 | Emma | Engineering | 135000 | 30 |
| 6 | Frank | Sales | 65000 | 24 |

### Requirements

Write a SQL query that:

1. Retrieves employees working in the **Engineering** department.
2. Includes only employees earning **at least $100,000**.
3. Returns only the `name` and `salary` columns.
4. Sorts employees by salary from **highest to lowest**.

**Expected output:**

| name | salary |
|---|---|
| Emma | 135000 |
| Alice | 120000 |

### Your turn!

Write your SQL query.

I'll review it as a technical interviewer would, focusing on:

- ✅ Correctness
- ✅ SQL syntax
- ✅ Readability
- ✅ Performance considerations

**Once you solve this, we'll increase the difficulty.**