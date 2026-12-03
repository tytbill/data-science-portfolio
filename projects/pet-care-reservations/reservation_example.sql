PRAGMA foreign_keys = ON;

CREATE TABLE room (
    room_id INTEGER PRIMARY KEY,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    is_active INTEGER NOT NULL CHECK (is_active IN (0, 1))
);

CREATE TABLE boarding_room (
    room_id INTEGER PRIMARY KEY REFERENCES room (room_id),
    room_tier TEXT NOT NULL
);

CREATE TABLE daycare_area (
    room_id INTEGER PRIMARY KEY REFERENCES room (room_id),
    environment_type TEXT NOT NULL
);

CREATE TABLE room_features (
    room_id INTEGER NOT NULL REFERENCES room (room_id),
    feature TEXT NOT NULL,
    PRIMARY KEY (room_id, feature)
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

CREATE TABLE insurance (
    insurance_id INTEGER PRIMARY KEY,
    plan_label TEXT NOT NULL
);

CREATE TABLE invoice (
    invoice_id INTEGER PRIMARY KEY,
    reservation_id INTEGER NOT NULL REFERENCES reservation (reservation_id),
    insurance_id INTEGER REFERENCES insurance (insurance_id),
    total_cents INTEGER NOT NULL CHECK (total_cents >= 0)
);

CREATE TABLE inventory_item (
    item_id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL
);

CREATE TABLE consumes (
    reservation_id INTEGER NOT NULL REFERENCES reservation (reservation_id),
    item_id INTEGER NOT NULL REFERENCES inventory_item (item_id),
    quantity_consumed INTEGER NOT NULL CHECK (quantity_consumed > 0),
    PRIMARY KEY (reservation_id, item_id)
);

CREATE TABLE shift (
    shift_id INTEGER PRIMARY KEY,
    starts_at TEXT NOT NULL
);

CREATE TABLE tracks (
    reservation_id INTEGER NOT NULL REFERENCES reservation (reservation_id),
    shift_id INTEGER NOT NULL REFERENCES shift (shift_id),
    PRIMARY KEY (reservation_id, shift_id)
);

CREATE TABLE placed_in (
    pet_id INTEGER NOT NULL REFERENCES pet (pet_id),
    room_id INTEGER NOT NULL REFERENCES room (room_id),
    PRIMARY KEY (pet_id, room_id)
);

INSERT INTO room VALUES (101, 1, 1), (102, 1, 1), (201, 8, 1), (103, 1, 0);
INSERT INTO boarding_room VALUES (101, 'standard'), (102, 'quiet'), (103, 'standard');
INSERT INTO daycare_area VALUES (201, 'indoor');
INSERT INTO room_features VALUES (101, 'window'), (102, 'sound insulation');
INSERT INTO customer (customer_id) VALUES (1);
INSERT INTO pet (pet_id, customer_id) VALUES (1, 1);
INSERT INTO reservation VALUES
    (1, 1, 1, 101, '2026-01-03 09:00', '2026-01-03 12:00', 'confirmed'),
    (2, 1, 1, 102, '2026-01-03 08:00', '2026-01-03 10:00', 'confirmed'),
    (3, 1, 1, 102, '2026-01-03 10:00', '2026-01-03 11:00', 'cancelled');
INSERT INTO insurance VALUES (1, 'Example plan');
INSERT INTO invoice VALUES (1, 1, 1, 3500);
INSERT INTO inventory_item VALUES (1, 'Meal portion');
INSERT INTO consumes VALUES (1, 1, 1);
INSERT INTO shift VALUES (1, '2026-01-03 08:00');
INSERT INTO tracks VALUES (1, 1);
INSERT INTO placed_in VALUES (1, 101);

WITH requested_window (starts_at, ends_at) AS (
    VALUES ('2026-01-03 10:00', '2026-01-03 11:00')
)
SELECT room.room_id
FROM room
JOIN boarding_room USING (room_id)
CROSS JOIN requested_window
WHERE room.is_active = 1
AND NOT EXISTS (
    SELECT 1
    FROM reservation
    WHERE reservation.room_id = room.room_id
      AND reservation.status = 'confirmed'
      AND reservation.starts_at < requested_window.ends_at
      AND reservation.ends_at > requested_window.starts_at
)
ORDER BY room.room_id;
