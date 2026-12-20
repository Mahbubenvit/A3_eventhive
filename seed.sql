-- Sample data. Run once, after schema.sql.
-- Triggers calculate available_seats and total_price.
BEGIN;

INSERT INTO users (id, name, email, password_hash, role) VALUES
(1, 'Farah Ahmed', 'farah@example.com', 'dummy_hash_1', 'organizer'),
(2, 'Sami Khan',   'sami@example.com',  'dummy_hash_2', 'organizer'),
(3, 'Nadia Islam', 'nadia@example.com', 'dummy_hash_3', 'attendee'),
(4, 'Arif Rahman', 'arif@example.com',  'dummy_hash_4', 'attendee'),
(5, 'Jui Roy',     'jui@example.com',   'dummy_hash_5', 'attendee');

-- Event 104 starts at 300 and is raised to 350 after booking 7
INSERT INTO events (id, title, description, category, date, location,
                    total_seats, available_seats, price, organizer_id) VALUES
(101, 'SQL Bootcamp',   'Hands-on SQL training',  'tech',     '2027-02-12 10:00+06', 'Dhaka',      12, 12, 500, 1),
(102, 'Acoustic Night', 'Live acoustic music',    'music',    '2027-02-08 18:00+06', 'Dhaka',      10, 10, 800, 2),
(103, 'Git Workshop',   'Version control basics', 'tech',     '2027-02-01 09:00+06', 'Online',     20, 20,   0, 1),
(104, 'SQL Bootcamp',   'Weekend SQL training',   'tech',     '2027-02-20 10:00+06', 'Chattogram',  6,  6, 300, 2),
(105, 'Design Lab',     'Design practice',        'workshop', '2027-02-18 15:00+06', 'Khulna',     25, 25, 350, 1),
(106, 'Cloud Basics',   'Introduction to cloud',  'tech',     '2027-01-31 14:00+06', 'Online',     15, 15, 250, 2),
(107, 'Photo Walk',     'Outdoor photography',    'workshop', '2027-02-14 08:00+06', 'Sylhet',     10, 10, 600, 2);

INSERT INTO bookings (id, event_id, attendee_id, tickets_booked) VALUES
(1, 101, 3, 2), (2, 102, 4, 4), (3, 101, 2, 1), (4, 104, 3, 1),
(5, 102, 3, 1), (6, 101, 5, 3), (7, 104, 4, 2);

UPDATE events SET price = 350 WHERE id = 104;

INSERT INTO bookings (id, event_id, attendee_id, tickets_booked) VALUES
(8, 102, 1, 1), (9, 104, 5, 1), (10, 106, 4, 2), (11, 104, 3, 2),
(12, 101, 4, 2), (13, 107, 3, 2), (14, 107, 5, 2), (15, 107, 1, 1);

UPDATE bookings SET status = 'cancelled' WHERE id IN (5, 10, 12);

-- Move the ID counters past the hand-written IDs
SELECT setval(pg_get_serial_sequence('users', 'id'),    (SELECT max(id) FROM users));
SELECT setval(pg_get_serial_sequence('events', 'id'),   (SELECT max(id) FROM events));
SELECT setval(pg_get_serial_sequence('bookings', 'id'), (SELECT max(id) FROM bookings));

COMMIT;
