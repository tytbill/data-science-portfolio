# Reservation module design

This is a portfolio write-up of my part of the IEOR 215 design review. The team designed the database for a fictional pet boarding and daycare business.

| Relation | Design role |
| --- | --- |
| Invoice | Tracks payment and discount information and references the reservation and, where applicable, insurance. |
| Reservation | Records booking times and status and references the customer, pet, and room. |
| Room | Stores shared room properties such as capacity and operational status. |
| Boarding_Room | Uses the room identifier and adds the boarding tier. |
| Daycare_Area | Uses the room identifier and adds the environment type. |
| Consumes | Links reservations with inventory items and records quantities consumed. |
| Tracks | Links reservations with care shifts. |
| Placed_In | Links pets and rooms. |
| Room_Features | Stores one feature per room and feature pair. |

In the design review, I explained how foreign keys carry the entity relationships into the relational model. I also covered why the room subtypes share the parent identifier, how the three bridge tables handle many-to-many relationships, and how the feature relation represents a multivalued attribute.

The [portfolio database](reservation_demo.sqlite) uses fictional records and simplified SQLite fields to demonstrate those relationships. The [SQL source](reservation_example.sql) creates the tables, loads the fixtures, and checks availability.
