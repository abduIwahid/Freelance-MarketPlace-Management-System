# Freelance Marketplace Management System

A **SQL-based database backend** for a freelance marketplace — managing freelancers, clients, projects, bids, and payments. Built as a Database Systems course project, with the emphasis on sound data design, optimized queries, and safe transaction handling.

## What's inside

```
Freelance MarketPlace Management System/
├── SQL Source Files/
│   ├── TBALE SCRIPT.sql       # Schema: all tables and constraints
│   ├── QUERIES.sql            # Core reporting and lookup queries
│   ├── VIEWS.sql              # Pre-built views for common reports
│   ├── STORED PROCEDURE.sql   # Encapsulated business operations
│   ├── FUNCTIONS.sql          # Reusable scalar/table functions
│   ├── TRIGGERS.sql           # Automatic integrity and audit actions
│   ├── INDEX.sql              # Indexes for query performance
│   └── COUNT.sql              # Aggregate / count checks
├── StarUML Model/
│   ├── ERD.mdj                # Entity-relationship diagram (StarUML)
│   └── EERD.mdj               # Enhanced ER diagram (StarUML)
└── Documentation/             # Full project documentation (PDF / DOCX)
```

## Design focus

- Normalized schema for freelancers, clients, projects, bids, and payments
- Views and stored procedures keep reporting logic inside the database
- Triggers and constraints protect data integrity (e.g. bid and payment consistency)
- Indexes on the columns used by the most frequent queries

## How to use

1. Create a database in your SQL server.
2. Run `TBALE SCRIPT.sql` to build the schema.
3. Run the remaining scripts (procedures, functions, views, triggers, indexes) in any order.
4. Use `QUERIES.sql` and `COUNT.sql` to explore and verify the data.

## Author

**Abdul Wahid** — BS Artificial Intelligence, COMSATS University Islamabad (Attock Campus)
GitHub: [github.com/abduIwahid](https://github.com/abduIwahid)
