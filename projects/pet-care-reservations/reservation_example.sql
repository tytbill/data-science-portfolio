PRAGMA foreign_keys = ON;

CREATE TABLE room (
    room_id INTEGER PRIMARY KEY
);

CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY
);

CREATE TABLE pet (
    pet_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customer (customer_id),
    UNIQUE (pet_id, customer_id)
);

CREATE TABLE reservation (
    reservation_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    pet_id INTEGER NOT NULL,
    room_id INTEGER NOT NULL REFERENCES room (room_id),
    starts_at TEXT NOT NULL,
    ends_at TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('confirmed', 'cancelled')),
    FOREIGN KEY (pet_id, customer_id) REFERENCES pet (pet_id, customer_id),
    CHECK (starts_at < ends_at)
);

INSERT INTO room (room_id) VALUES (101), (102);
INSERT INTO customer (customer_id) VALUES (1);
INSERT INTO pet (pet_id, customer_id) VALUES (1, 1);
INSERT INTO reservation VALUES
    (1, 1, 1, 101, '2026-01-03 09:00', '2026-01-03 12:00', 'confirmed'),
    (2, 1, 1, 102, '2026-01-03 08:00', '2026-01-03 10:00', 'confirmed'),
    (3, 1, 1, 102, '2026-01-03 10:00', '2026-01-03 11:00', 'cancelled');

WITH requested_window (starts_at, ends_at) AS (
    VALUES ('2026-01-03 10:00', '2026-01-03 11:00')
)
SELECT room.room_id
FROM room
CROSS JOIN requested_window
WHERE NOT EXISTS (
    SELECT 1
    FROM reservation
    WHERE reservation.room_id = room.room_id
      AND reservation.status = 'confirmed'
      AND reservation.starts_at < requested_window.ends_at
      AND reservation.ends_at > requested_window.starts_at
)
ORDER BY room.room_id;
