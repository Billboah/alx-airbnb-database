# Database Seed Script

## Overview

This folder contains SQL scripts for **populating the Airbnb clone database** with sample data.  
The sample data reflects **real-world usage** and can be used for testing queries.

---

## Files

- `seed.sql` → Inserts sample records into the database tables.
- `README.md` → Documentation for seed data.

---

## Sample Data Highlights

1. **Users**

   - Guests, hosts, and an admin.
   - Example emails: `alice@example.com`, `bob@example.com`.

2. **Properties**

   - Listings like _Beach House_ (hosted by Bob) and _City Apartment_ (hosted by Eric).

3. **Bookings**

   - Alice books the _Beach House_.
   - Diana books the _City Apartment_.

4. **Payments**

   - Alice pays with Stripe.
   - Diana pays with PayPal.

5. **Reviews**

   - Alice leaves a 5-star review for _Beach House_.
   - Diana leaves a 4-star review for _City Apartment_.

6. **Messages**
   - Example conversation between Alice (guest) and Bob (host).

---

## Usage

After running the schema script (`schema.sql`), run:

```sql
SOURCE seed.sql;
```
