# Entity List

User
Supplier
Customer
Rocket
Launch
Booking
Passenger
Invoice
Notification

## Entity List with Keys

1. **User**

   - `id`: (PK)

2. **Supplier**

   - `id`: (PK)
   - `user_id`: (FK)

3. **Customer**

   - `id`: (PK)
   - `user_id`: (FK)

4. **Rocket**

   - `id`: (PK)
   - `supplier_id`: (FK)

5. **Launch**

   - `id`: (PK)
   - `rocket_id`: (FK)

6. **Booking**

   - `id`: (PK)
   - `customer_id`: (FK)
   - `launch_id`: (FK)

7. **Passenger**

   - `id`: (PK)
   - `booking_id`: (FK)

8. **Invoice**

   - `id`: (PK)
   - `booking_id`: (FK)
   - `launch_id`: (FK)

9. **Notification**
   - `id`: (PK)
   - `user_id`: (FK)

## Entity List with Attributes

1.  **User**

- `id`: (PK)
- `email`: (\*)
- `password`: (\*)
- `name`: (\*)
- `role`: (\*) (customer, supplier, admin, operations, marketing, finance, IT)

2.  **Supplier**

- `id`: (PK)
- `user_id`: (FK)
- `contact_number`
- `payment_method`: (\*)
- `payment_details`: (\*)
- `website`
- `contact_email`

3.  **Customer**

- `id`: (PK)
- `user_id`: (FK)
- `contact_number`
- `payment_method`: (\*)
- `payment_details`: (\*)

4.  **Rocket**

- `id`: (PK)
- `supplier_id`: (FK)
- `name`: (\*)
- `capacity`: (\*) (>0)
- `destination_range`: (\*) (LEO, ISS, Moon, Mars)

5.  **Launch**

- `id`: (PK)
- `rocket_id`: (FK)
- `spaceport`: (\*)
- `launch_date`: (\*)
- `price_per_seat`: (\*) (>0)
- `status`: (\*) (scheduled, delayed, aborted)
- `seats_available`: (\*) (>=0) (%)

6.  **Booking**

- `id`: (PK)
- `customer_id`: (FK)
- `launch_id`: (FK)
- `booking_date`: (\*)
- `status`: (\*) (confirmed, cancelled)
- `total_price`: (\*) (>0) (%)

7.  **Passenger**

- `id`: (PK)
- `booking_id`: (FK)
- `name`: (\*)
- `age`: (\*) (>=18, <=70)

8.  **Invoice**

- `id`: (PK)
- `booking_id`: (FK)
- `launch_id`: (FK)
- `invoice_number`: (\*)
- `invoice_type`: (\*) (bill, refund, pro-forma)
- `invoice_date`: (\*)
- `amount`: (\*) (>0) (%)
- `payment_status`: (\*) (issued, paid, cancelled)

9.  **Notification**

- `id`: (PK)
- `user_id`: (FK)
- `message`: (\*)
- `status`: (\*) (sent, failed)
- `created_time`: (\*)
- `sent_date`: (\*)

## Relationships

1. **User** -> **Supplier** (One-to-Zero-or-One)

   - A user _can be_ one supplier.
   - A supplier _is_ one user.

2. **User** -> **Customer** (One-to-Zero-or-One)

   - A user _can be_ one customer.
   - A customer _is_ one user.

3. **Supplier** -> **Rocket** (One-to-Zero-or-Many)

   - A supplier _can provide_ many rockets.
   - A rocket _belongs to_ one supplier.

4. **Rocket** -> **Launch** (One-to-Zero-or-Many)

   - A rocket _can have_ many launches.
   - A launch _uses_ one rocket.

5. **Customer** -> **Booking** (One-to-Zero-or-Many)

   - A customer _can make_ many bookings.
   - A booking _is made by_ one customer.

6. **Launch** -> **Booking** (One-to-Zero-or-Many)

   - A launch _can include_ many bookings.
   - A booking _is for_ one launch.

7. **Booking** -> **Passenger** (One-to-One-or-Many)

   - A booking _must have_ at least one passenger.
   - A passenger _is part of_ one booking.

8. **Booking** -> **Invoice** (One-to-One-or-Many)

   - A booking _must generate_ at least one invoice.
   - An invoice _is for_ one booking.

9. **Launch** -> **Invoice** (One-to-One-or-Many)

   - A launch _must generate_ at least one invoice.
   - An invoice _is for_ one launch.

10. **User** -> **Notification** (One-to-Zero-or-Many)
    - A user _can receive_ many notifications.
    - A notification _is for_ one user.

## Diagram

```mermaid
erDiagram
    User ||--o| Supplier : "can be"
    User ||--o| Customer : "can be"
    Supplier ||--o{ Rocket : "provides"
    Rocket ||--o{ Launch : "has"
    Customer ||--o{ Booking : "makes"
    Launch ||--o{ Booking : "includes"
    Booking ||--|{ Passenger : "has"
    Booking ||--|{ Invoice : "generates"
    Launch ||--|{ Invoice : "generates"
    User ||--o{ Notification : "receives"
```
