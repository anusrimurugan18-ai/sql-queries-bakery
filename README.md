# Bakery Order Management Schema

## Problem
A small bakery takes customer orders for breads and cakes. It needs to track what was ordered, the order status and payments.

## ER diagram
```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CATEGORIES ||--o{ PRODUCTS : groups
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "appears in"
    ORDERS ||--o{ PAYMENTS : "paid by"

    CUSTOMERS {
        int customer_id PK
        text name
        text phone UK
    }
    CATEGORIES {
        int category_id PK
        text name UK
    }
    PRODUCTS {
        int product_id PK
        int category_id FK
        text name UK
        numeric price
        int is_active
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        text ordered_at
        text status
    }
    ORDER_ITEMS {
        int order_id PK, FK
        int product_id PK, FK
        int quantity
        numeric unit_price
    }
    PAYMENTS {
        int payment_id PK
        int order_id FK
        numeric amount
        text method
        text paid_at
    }
```

## Normalisation
- **1NF:** every column holds one value. Ordered products are rows in `order_items`, not a list in `orders`.
- **2NF:** in `order_items`, `quantity` and `unit_price` depend on the whole key (`order_id`, `product_id`).
- **3NF:** no non-key column depends on another non-key column. Customer and category details live in their own tables.

## Design decisions
- `unit_price` is stored per order line because it records the price at the time of sale. `products.price` can change later.
- Order totals come from the `order_totals` view, so they cannot go out of sync.
- Products in past orders cannot be deleted. Set `is_active = 0` instead.
- An order can have several payments, which allows advance and balance.

## Limitations
The schema does not stop overpayment or an order with no items. The application would need to check these.

## How to run
Requires SQLite 3.
```
sqlite3 bakery.db < schema.sql
sqlite3 bakery.db < sample_data.sql
sqlite3 bakery.db "SELECT * FROM order_totals;"
```
