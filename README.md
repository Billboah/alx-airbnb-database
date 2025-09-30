# Airbnb Clone Database

## Overview

This project provides a normalized relational database schema and sample data for an Airbnb clone.  
It includes scripts for creating the schema, populating it with realistic sample data, and documentation on normalization and design decisions.

---

## Entity Relationship Diagram

The database structure is illustrated below:

![Entity Relationship Diagram](ERD/erd-diagram.png)

---

## Structure

- **database-script-0x01/**

  - [`schema.sql`](database-script-0x01/schema.sql): SQL script to create all tables, constraints, and indexes.
  - [`README.md`](database-script-0x01/README.md): Documentation for the schema script.

- **database-script-0x02/**

  - [`seed.sql`](database-script-0x02/seed.sql): Inserts sample data (users, properties, bookings, payments, reviews, messages).
  - [`README.md`](database-script-0x02/README.md): Documentation for seed data.

- **ERD/**

  - [`erd-diagram.png`](ERD/erd-diagram.png): Entity Relationship Diagram.
  - [`requirements.md`](ERD/requirements.md): Entity descriptions, constraints, and indexing notes.

- [`normalization.md`](normalization.md):
  - Explains normalization steps (1NF, 2NF, 3NF) and how they are applied.

---

## Usage

1. **Create the schema**  
   In your SQL client, run:

   ```sql
   SOURCE database-script-0x01/schema.sql;
   ```

2. **Insert sample data**  
   After the schema is created, run:
   ```sql
   SOURCE database-script-0x02/seed.sql;
   ```

---

## Features

- Normalized to 3NF: Avoids redundancy and ensures data consistency.
- Comprehensive sample data: Users, properties, bookings, payments, reviews, and messages.
- Clear documentation: ERD, normalization, and table/relationship details.

---

## License

This project is for educational purposes.
