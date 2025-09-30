# Database Schema Script

## Overview

This folder contains the SQL script for creating the **Airbnb clone database schema**.  
The schema follows **3NF normalization** principles and includes constraints, indexes, and relationships.

---

## Files

- `schema.sql` → Defines the database schema (tables, constraints, indexes).
- `README.md` → Documentation for this script.

---

## Tables and Relationships

1. **User**

   - Stores user details.
   - Unique constraint on `email`.
   - Role defined as ENUM: `guest`, `host`, `admin`.

2. **Property**

   - Represents listings posted by hosts.
   - `host_id` references `user(user_id)`.

3. **Booking**

   - Stores reservation details.
   - References both `property` and `user`.

4. **Payment**

   - Stores payments made for bookings.
   - References `booking(booking_id)`.

5. **Review**

   - Stores user reviews for properties.
   - `rating` must be between **1–5**.
   - References both `property` and `user`.

6. **Message**
   - Represents private communication between users.
   - `sender_id` and `recipient_id` reference `user(user_id)`.

---

## Indexing

- **Primary keys** → Automatically indexed.
- Additional indexes:
  - `user.email`
  - `property.host_id`
  - `booking.property_id`, `booking.user_id`
  - `payment.booking_id`
  - `review.property_id`
  - `message.sender_id`, `message.recipient_id`

---

## Usage

Run the following command inside your SQL client:

```sql
SOURCE schema.sql;
```
