
# Week 9 - Database Design, Constraints, and Normalization

## Week 9 Lesson 1 - Task 1

**System:** A student organization: its members, its events, and who registered for what.

```mermaid
erDiagram
    org_students ||--o{ org_registrations : has
    org_events ||--o{ org_registrations : receives

    org_students {
        INT_UNSIGNED id PK
        VARCHAR_100 full_name
        VARCHAR_150 email UK
    }

    org_events {
        INT_UNSIGNED id PK
        VARCHAR_100 event_name
        DATE event_date
    }

    org_registrations {
        INT_UNSIGNED id PK
        INT_UNSIGNED student_id FK
        INT_UNSIGNED event_id FK
        DATE registration_date
    }
```

### Relationships

- **One-to-many:** One student can have many registrations; one event can have many registrations.
- **Many-to-many:** Students and events have a many-to-many relationship, resolved by the junction table `org_registrations`.
- `UNIQUE (student_id, event_id)` prevents a student from registering twice for the same event.

### Foreign Keys and ON DELETE Policies

| Foreign Key | Policy | Reason |
|---|---|---|
| `student_id` → `org_students.id` | `RESTRICT` | A student with registrations must not be deleted silently. Registrations must be removed first. |
| `event_id` → `org_events.id` | `CASCADE` | If an event is cancelled and deleted, its registrations are also deleted. |

### Why These Keys?

- Surrogate `id` primary keys are used because email addresses can change.
- `email` is `UNIQUE` to prevent duplicate email addresses without using email as the primary key.

---

## Week 9 Lesson 1 - Task 2

### Database Errors Encountered

**Error 1062 - Duplicate Entry**

```text
#1062 - Duplicate entry 'asneakasan5@gmail.com' for key 'email'
```

This error happens when an email address that already exists is inserted again into a column with a UNIQUE constraint.

**Error 1452 - Foreign Key Constraint Fails**

```text
#1452 - Cannot add or update a child row: a foreign key constraint fails
```

This happens when a registration references a student ID that does not exist in the parent table.

**Error 1406 - Data Too Long**

```text
#1406 - Data too long for column 'full_name' at row 1
```

This happens when the inserted name is longer than the maximum length allowed by the column.

---

## Week 9 Lesson 1 - Task 3

### Problems in the Bad Table

#### 1NF - First Normal Form

A table must have one value per cell and must not contain repeating groups.

Problems:
- `customer_tel` holds two phone numbers in one cell (`09000000001, 09000000002`).
- `items` holds several products and quantities in one cell (`Coke x2, Bread x1, Load x1`).

Fix:
- Phone numbers are stored in `norm_customer_phones`.
- Order lines are stored in `norm_order_items`, with one row per order per product.

#### Missing Primary Key

- `bad_orders` has no primary key, so duplicate `order_id` values are possible.
- Every normalized table has a primary key.
- `norm_order_items` uses the composite primary key `(order_id, product_id)`.

#### 2NF - Second Normal Form

A table must not have partial dependencies on a composite key.

- `bad_orders` has no composite key, so 2NF is not violated in that table.
- In `norm_order_items`, `quantity` depends on both `order_id` and `product_id`, so it belongs there.
- The product name depends only on `product_id`, so it belongs in `norm_products`.

#### 3NF - Third Normal Form

A non-key column must not depend on another non-key column.

Problems and fixes:
- `customer_tel` is a fact about the customer, not the order. It belongs in `norm_customers` and `norm_customer_phones`.
- `supplier_tel` is a fact about the supplier. It belongs in `norm_suppliers`.
- Each order has one supplier. For example, Order 4 uses Supplier B even though it contains Bread, which Supplier A supplies in Orders 1 and 2. Therefore, `supplier_id` belongs in `norm_orders`, not in the product table.

### Normalized Schema

- `norm_customers` 1-to-many `norm_customer_phones`
- `norm_customers` 1-to-many `norm_orders`
- `norm_suppliers` 1-to-many `norm_orders`
- `norm_orders` 1-to-many `norm_order_items`
- `norm_order_items` many-to-1 `norm_products`

### Query the Bad Table Could Not Answer

```sql
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM norm_order_items oi
JOIN norm_products p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;
```

**Result:**

| Product | Units Sold |
|---|---:|
| Milk | 5 |
| Bread | 4 |
| Coke | 3 |
| Load | 1 |
