# Airbnb Database Design

## ERD

![Airbnb ERD](./erd-diagram.png)

## Entities

- **User**: Stores guests, hosts, admins.
- **Property**: Listings created by hosts.
- **Booking**: Reservations made by users for properties.
- **Payment**: Payments made for bookings.
- **Message**: Communication between users.
- **Review**: Feedback from users on properties.

## Key Constraints

### User Table

- `user_id`: Primary Key (UUID).
- `email`: UNIQUE constraint.
- `first_name`, `last_name`, `email`, `password_hash`, `role`: NOT NULL.

### Property Table

- `property_id`: Primary Key (UUID).
- `host_id`: Foreign Key → `User(user_id)`.
- `name`, `location`, `price_per_night`: NOT NULL.

### Booking Table

- `booking_id`: Primary Key (UUID).
- `property_id`: Foreign Key → `Property(property_id)`.
- `user_id`: Foreign Key → `User(user_id)`.
- `status`: ENUM(`pending`, `confirmed`, `canceled`) with NOT NULL constraint.

### Payment Table

- `payment_id`: Primary Key (UUID).
- `booking_id`: Foreign Key → `Booking(booking_id)`.
- Ensures each payment is linked to a valid booking.

### Review Table

- `review_id`: Primary Key (UUID).
- `property_id`: Foreign Key → `Property(property_id)`.
- `user_id`: Foreign Key → `User(user_id)`.
- `rating`: CHECK (1 ≤ rating ≤ 5), NOT NULL.

### Message Table

- `message_id`: Primary Key (UUID).
- `sender_id`: Foreign Key → `User(user_id)`.
- `recipient_id`: Foreign Key → `User(user_id)`.
- `message_body`: NOT NULL.

## Indexing

- **Primary Keys**: Indexed automatically (`user_id`, `property_id`, `booking_id`, `payment_id`, `review_id`, `message_id`).
- **Additional Indexes**:
  - `User.email` → speeds up login and uniqueness checks.
  - `Property.property_id` → faster joins with bookings.
  - `Booking.property_id` → improves query performance on reservations.
  - `Payment.booking_id` → ensures quick lookup for payments.
