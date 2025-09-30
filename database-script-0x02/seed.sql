-- Airbnb Database Seed Data
-- Run this AFTER schema.sql has been executed.

-- ================================
-- USERS
-- ================================
INSERT INTO user (user_id, first_name, last_name, email, password_hash, phone_number, role)
VALUES
    (UUID(), 'Alice', 'Johnson', 'alice@example.com', 'hashed_pw1', '+233201234567', 'guest'),
    (UUID(), 'Bob', 'Williams', 'bob@example.com', 'hashed_pw2', '+233541112233', 'host'),
    (UUID(), 'Charlie', 'Brown', 'charlie@example.com', 'hashed_pw3', '+233501234567', 'admin'),
    (UUID(), 'Diana', 'Smith', 'diana@example.com', 'hashed_pw4', '+233245678910', 'guest'),
    (UUID(), 'Eric', 'Taylor', 'eric@example.com', 'hashed_pw5', '+233599887766', 'host');

-- ================================
-- PROPERTIES
-- ================================
INSERT INTO property (property_id, host_id, name, description, location, price_per_night)
VALUES
    (UUID(), (SELECT user_id FROM user WHERE email='bob@example.com'), 'Beach House', 'Cozy house near the ocean', 'Accra', 120.00),
    (UUID(), (SELECT user_id FROM user WHERE email='eric@example.com'), 'City Apartment', 'Modern apartment in downtown', 'Kumasi', 90.00);

-- ================================
-- BOOKINGS
-- ================================
INSERT INTO booking (booking_id, property_id, user_id, start_date, end_date, total_price, status)
VALUES
    (UUID(),
     (SELECT property_id FROM property WHERE name='Beach House'),
     (SELECT user_id FROM user WHERE email='alice@example.com'),
     '2025-10-15', '2025-10-20', 600.00, 'confirmed'),
    (UUID(),
     (SELECT property_id FROM property WHERE name='City Apartment'),
     (SELECT user_id FROM user WHERE email='diana@example.com'),
     '2025-11-01', '2025-11-05', 360.00, 'pending');

-- ================================
-- PAYMENTS
-- ================================
INSERT INTO payment (payment_id, booking_id, amount, status)
VALUES
    (UUID(),
     (SELECT booking_id FROM booking WHERE status='confirmed'),
     600.00, 'stripe'),
    (UUID(),
     (SELECT booking_id FROM booking WHERE status='pending'),
     360.00, 'paypal');

-- ================================
-- REVIEWS
-- ================================
INSERT INTO review (review_id, property_id, user_id, rating, comment)
VALUES
    (UUID(),
     (SELECT property_id FROM property WHERE name='Beach House'),
     (SELECT user_id FROM user WHERE email='alice@example.com'),
     5, 'Amazing experience! Clean and cozy.'),
    (UUID(),
     (SELECT property_id FROM property WHERE name='City Apartment'),
     (SELECT user_id FROM user WHERE email='diana@example.com'),
     4, 'Great location, but a bit noisy.');

-- ================================
-- MESSAGES
-- ================================
INSERT INTO message (message_id, sender_id, recipient_id, message_body)
VALUES
    (UUID(),
     (SELECT user_id FROM user WHERE email='alice@example.com'),
     (SELECT user_id FROM user WHERE email='bob@example.com'),
     'Hi Bob, I would like to know if your Beach House has Wi-Fi.'),
    (UUID(),
     (SELECT user_id FROM user WHERE email='bob@example.com'),
     (SELECT user_id FROM user WHERE email='alice@example.com'),
     'Hi Alice, yes the Beach House has high-speed Wi-Fi.');
