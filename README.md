# Library Management System – MySQL Database (Question 1)

## Overview
This project implements a **full-featured relational database** for a **Library Management System** using **MySQL**.  
The schema models real-world library operations such as **book lending, reservations, fines, payments, and staff management**.

---

## Features
- **Members** can borrow, reserve, and return books.  
- **Books** are linked to categories, authors, and publishers.  
- **Staff** process transactions and are tracked in an audit log.  
- **Loans** manage book lending, including due dates and return tracking.  
- **Reservations** allow members to reserve unavailable books.  
- **Fines & Payments** handle overdue penalties and payment records.  
- **AuditLog** ensures accountability by recording all system actions.  

---

## Database Schema

### Main Entities
- **Members** – Library users (students, teachers, external).  
- **Books** – With categories, publishers, and multiple authors.  
- **Loans** – Records book borrowings with due and return dates.  
- **Reservations** – Queue system for unavailable books.  
- **Fines & Payments** – Tracks overdue fines and their settlement.  
- **Staff & Transactions** – Manages who processes book loans/returns.  
- **AuditLog** – Logs all critical actions for transparency.  

### Relationships
- **One-to-Many**:  
  - Members → Loans  
  - Books → Loans  
  - Staff → Transactions  
- **Many-to-Many**:  
  - Books ↔ Authors (via `BookAuthors`)  
- **One-to-One**:  
  - Fines → Payments  

---

## Installation & Setup

1. Clone/download this repository.  
2. Open MySQL and run the `.sql` file:  
   ```sql
   SOURCE LibraryDB.sql;