# Lesson 4 — SQL JOINs

**Difficulty:** 🟡 Medium  
**Priority:** Very high for backend interviews.

JOINs allow us to combine records from multiple tables based on a related column.

Consider these two tables, which we'll also use for our upcoming exercises.

**Table: `customers`**

| customer_id (PK) | name | city |
|---:|---|---|
| 101 | Alice | San Jose |
| 102 | Bob | Cupertino |
| 103 | Charlie | San Jose |
| 104 | David | Sunnyvale |
| 105 | Emma | San Jose |

**Table: `orders`**

| order_id (PK) | customer_id (FK) | amount | status |
|---:|---:|---:|---|
| 1 | 101 | 120 | completed |
| 2 | 102 | 200 | completed |
| 3 | 101 | 180 | completed |
| 4 | 103 | 500 | cancelled |
| 5 | 102 | 150 | completed |
| 6 | 101 | 400 | pending |
| 7 | 103 | 250 | completed |
| 8 | 104 | 100 | completed |

Notice that Emma has no orders, while Alice has multiple orders. This represents a **one-to-many relationship**.

## 1. INNER JOIN

Returns only records with matching values in both tables.

```sql
SELECT c.name, o.order_id, o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
```

**Result:**

| name | order_id | amount |
|---|---:|---:|
| Alice | 1 | 120 |
| Bob | 2 | 200 |
| Alice | 3 | 180 |
| Charlie | 4 | 500 |
| Bob | 5 | 150 |
| Alice | 6 | 400 |
| Charlie | 7 | 250 |
| David | 8 | 100 |

Emma is excluded because she has no matching orders.

Note that `JOIN` and `INNER JOIN` are equivalent.

## 2. LEFT JOIN

Returns all records from the left table, even when there is no matching record in the right table.

```sql
SELECT c.name, o.order_id, o.amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
```

The result contains all eight previous records, plus:

| name | order_id | amount |
|---|---:|---:|
| Emma | NULL | NULL |

When there is no matching record, columns from the right table contain `NULL`.

## 3. Types of JOINs — Quick comparison

| JOIN | Matching records | Unmatched left records | Unmatched right records |
|---|:---:|:---:|:---:|
| INNER JOIN | ✅ | ❌ | ❌ |
| LEFT JOIN | ✅ | ✅ | ❌ |
| RIGHT JOIN | ✅ | ❌ | ✅ |
| FULL OUTER JOIN | ✅ | ✅ | ✅ |

We'll primarily focus on `INNER JOIN` and `LEFT JOIN` because of their importance in backend development.

## 4. Table aliases

```sql
FROM customers c
JOIN orders o
```

Here, `c` and `o` are aliases for the tables.

They make queries shorter and help resolve ambiguity when multiple tables contain columns with the same name, such as `customer_id`.

---