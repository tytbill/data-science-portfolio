# Pet Care Reservation Database

*UC Berkeley · IEOR 215 · Team database design project*

## Question

How can a fictional pet-care business track a pet's reservation, the resources it needs, and the corresponding invoice?

## My contribution

I presented the Reservation module and explained how its extended entity–relationship diagram maps to a relational schema. I covered the role of foreign keys, the boarding-room and daycare-area subtypes of Room, the bridge tables for many-to-many relationships, and a separate table for room features.

## Design

- A reservation links the customer, the pet, and the allocated room. An invoice references the reservation for billing.
- A shared room identifier supports the boarding-room and daycare-area subtypes.
- A separate room-feature relation lets a room have multiple features without repeating columns in Room.

## Run the example

The [design notes](reservation-design.md) document the nine relations I presented. The [downloadable SQLite database](reservation_demo.sqlite) and [SQL source](reservation_example.sql) provide a portfolio implementation of that module with fictional records. The SQL demonstration includes a time-overlap query for active boarding rooms.

From this folder, run the following command with the SQLite CLI:

```sh
sqlite3 :memory: < reservation_example.sql
```

Expected result is room `102`. Room `101` already has an overlapping confirmed booking. Room `103` is inactive, and room `201` is a daycare area. The query uses half-open time intervals, allowing a reservation to start when another ends. This example checks availability for reading. A production system would also need to protect the booking write against concurrency.

[Back to portfolio](../../README.md)
