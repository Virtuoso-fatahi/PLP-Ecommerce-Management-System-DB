# 🛒 E-commerce Store Database

## Project Overview
This project is an Ecommerce Management System database built with MySQL. It models how an ecommerce store manages products, users, categories, orders, ordered Items, and payments.

This project manages the following entities:

- **Users (customers)**
- **Products**
- **Orders**
- **Order Items** (products within an order)
- **Categories** (products can belong to categories)
- **Payments**

## 🔗 Entity Relationships

### One-to-Many
- A user can place many orders
- A product can have many order items
- A category can contain many products

### Many-to-Many
- Orders ↔ Products (via OrderItems)

### One-to-One
- Each order has one payment

Users
 └──< Orders
       ├──< OrderItems >──┐
                          Products >── Categories

Orders ──1:1── Payments

# ER Link 
https://dbdiagram.io/d/Ecommerce_Store_ER-68d3d21dd2b621e422b6a7be
