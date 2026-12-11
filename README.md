# EyeCare: Optical Shop Database 👓

A MySQL database for an optical shop that sells prescription glasses and sunglasses. It stores customers, products and orders, and links each order to the customer who placed it and the products in it.

Team project for the **Database Systems** course at Umm Al-Qura University (Spring 2026).

## The scenario

When a customer visits the shop, an employee records their name, phone number and ID. The customer then goes to the examination room to check their vision, chooses suitable glasses from the available products, and the employee creates an order with the product details and price. Each order is linked to the customer and the products, so the shop can track purchases and manage its inventory.

## Design

**Entities:** Customer, Order, Product, and Order_Product (the link table)

**Relationships:**
- Customer → Order: one-to-many (1:M)
- Order ↔ Product: many-to-many (M:N), resolved with `ORDER_PRODUCT`

| ER diagram | Relational schema |
|---|---|
| ![ER diagram](docs/er-diagram.png) | ![Relational schema](docs/relational-schema.png) |

## Files

| File | What's in it |
|---|---|
| [`sql/eyecare.sql`](sql/eyecare.sql) | Creates the database and tables with primary keys, foreign keys and constraints (`NOT NULL`, `UNIQUE`), then inserts sample data |
| [`sql/queries.sql`](sql/queries.sql) | The queries: `WHERE`, `COUNT` / `SUM` / `AVG` with `GROUP BY`, a 4-table `JOIN`, a subquery and a view |

## Run it

In MySQL Workbench (or the MySQL command line), run the two files in order:

```sql
SOURCE sql/eyecare.sql;
SOURCE sql/queries.sql;
```

## Example queries

Who bought which product (joining four tables):

```sql
SELECT C.First_Name, C.Last_Name, P.Brand, P.Type, P.Price
FROM CUSTOMER C
JOIN ORDERS O         ON C.Customer_ID = O.Customer_ID
JOIN ORDER_PRODUCT OP ON O.Order_ID = OP.Order_ID
JOIN PRODUCT P        ON OP.Product_ID = P.Product_ID;
```

Orders above the average price (subquery):

```sql
SELECT Order_ID, Total_Price
FROM ORDERS
WHERE Total_Price > (SELECT AVG(Total_Price) FROM ORDERS);
```

## My part (Lamar Batouk)

- Checked that the scenario, ER diagram and relational schema matched each other
- Designed the schema, created the tables with constraints and inserted the records
- Wrote all the SQL queries (conditions, aggregates, joins, subquery and view) and captured their outputs
- Collected the screenshots and submitted the final report

## What I learned

Turning a real business scenario into entities and relationships, drawing an ER diagram and converting it to a relational schema, creating tables with keys and constraints, and writing SQL with conditions, aggregates, joins, subqueries and views.

## Tools

MySQL · MySQL Workbench

## Team

Raghad Almatrfy, Lamar Batouk and Wajd Al-Haibi. Instructor: Dr. Wajanat Rayes.

> The sample customer names and phone numbers are made up.
