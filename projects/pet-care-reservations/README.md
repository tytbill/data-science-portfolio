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

The portfolio includes a [small SQLite example](reservation_example.sql) with fictional records. It demonstrates the core booking relationships and uses a time-overlap query to check which rooms are available for a specified window.

From this folder, run the following command with the SQLite CLI:

```sh
sqlite3 :memory: < reservation_example.sql
```

Expected result is room `102`. Room `101` already has an overlapping confirmed booking. The query uses half-open time intervals, allowing one reservation to start when another ends. This example checks availability for reading. In a production system, a transaction or database constraint would also protect the booking write against concurrent reservations.

[Back to portfolio](../../README.md)
