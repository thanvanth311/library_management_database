# 📚 Library Management Relational Database System

A comprehensive, production-grade PostgreSQL database designed to manage a library ecosystem. This project simulates real-world backend operations including book inventory tracking, member checkouts, returns, cascade deletes, and an automated late fee fine management tracking layer.

## 📊 Database Architecture (Schema Blueprint)

The system is built using a highly optimized Relational Schema across 5 core tables:
1. **categories**: Handles multi-genre organization.
2. **members**: Tracks library users with unique data restrictions.
3. **books**: Manages book details and live inventory asset levels.
4. **borrow_records**: Central ledger connecting members to active loans.
5. **fines**: An advanced financial tracking layer handling late return fees.

---

## 🛡️ Core Data Integrity Features

* **Inventory Protection (`CHECK` Constraint):** Prevents human data entry errors by explicitly blocking a book's `quantity` from ever dropping below `0`.
* **Automated Data Maintenance (`CASCADE` / `SET NULL`):** 
  * Deleting a library member automatically sweeps and purges their active borrowing receipts to prevent broken data structures.
  * Deleting a genre category sets book links to `NULL` safely without accidentally destroying the book inventory rows.

---

## 🚀 Key Database Performance Queries Built

### 1. Active Checkout Ledger (Multi-Table `INNER JOIN`)
Combines transactional receipts with student names and book titles to show active library loans where `return_date IS NULL`.

### 2. Heavy Readers Leaderboard (`GROUP BY` & Aggregations)
Crunches thousands of history logs using `COUNT()` and `GROUP BY` to instantly output the top 3 most active readers in descending order.

### 3. Inventory Density Report (`SUM()`)
Sums up individual book asset distributions to provide the administration with exact stock counts per category.

---

## 🛠️ How to Setup & Run This Project

1. Ensure **PostgreSQL** and **pgAdmin** are installed on your machine.
2. Create a fresh database named `library_management`:
   ```sql
   CREATE DATABASE library_management;
   ```
3. Import and execute the `database_setup.sql` file included in this repository to instantly build the structural schema and load the entire sample dataset of over 50 rows!
