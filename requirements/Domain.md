# Astro Bookings domain model

> Travelers book tickets for the trips offered

Starting with the [letters with requirements](https://github.com/AstroBookings/.github/wiki/Requirements) received from Astro Bookings department managers, we performed an online event storm with all of them.

After that meeting, we could distill the **problem space** as lists of knowledge items.

## Events

- Booking confirmed by traveler
- Booking annulled by traveler
- Trip offered by the operator
- Trip canceled by the operator
- Operator affiliated
- Traveler registered
- Reservation paid by the traveler
- Trip charged to the operator
- Traveler upgraded to VIP

## Concepts

- Trip
- Booking
- Ticket
- Traveler
- Passenger
- VIP Traveler
- Operator
- Loyal operator
- Flight only
- Flight with a hotel stay

## Processes

- Publish trip offer on the web
- Notify offer to VIP traveler by email
- Notify every booking to the operator
- Notify every booking annulation to the operator
- Notify trip cancellation to the traveler by email
- Send trip invoice to provider
- Mark a traveler as a VIP
- Mark an operator as Loyal
- Approve an operator 
- Reject an operator 

## Rules

- The first 10 trips are charged 1% of what travelers finally paid to the operator
- Next trips are charged 0.5% of what travelers finally paid to the operator
- Travelers ticket annulations are charged based on time to launch
- Any traveler can book tickets up to 4 passengers per trip
- VIP travelers can book tickets up to 6 passengers per trip
- Any traveler with more than 2 trips is considered a VIP

## ✒️ Diagrams

### 1️⃣ Context diagram

> [_More info on Level 1 of C4 diagram model_](https://c4model.com/#SystemContextDiagram)

#### [⌨️ See the context diagram textual definition with DSL](https://github.com/AstroBookings/.github/wiki/requirements/context.diagram.dsl)

![Context image](https://github.com/AstroBookings/.github/wiki/requirements/AstroBookings-SystemContext.png)

### ➡️ Events flow

Domain events will be ordered in a timeline.
Connected with actors.

> 🚧 To be done...
