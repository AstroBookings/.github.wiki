# Astro Bookings domain model

> Travelers book tickets for the trips offered

Starting with the [letters with requirements](https://github.com/AstroBookings/.github/wiki/Requirements) received from Astro Bookings department managers, we performed an online event storm with all of them.

After that meeting, we could distill the **problem space** as lists of knowledge items.

## Events

- **Operator** affiliated to **Agency**
- **Trip** offered by the **Operator**
- **Trip** notified by email to **VIP Traveler**
- **Trip** promoted on web by **Agency**
- **Traveler** registered at the **Agency**
- **Booking** availability verified by **Operator**
- **Booking** payment satisfied by **Traveler**
- **Booking** confirmed to **Operator**
- **Booking** annulled by **Traveler**
- **Trip** canceled by the **Operator**
- **Booking** payment refunded to **Traveler**
- **Fee** charged to **Operator**

## Concepts

- **Agency** AstroBookings, the e-commerce intermediary
- **Booking** a reservation to trip for one or more passengers
- **Fee** our charged commission
- **Loyal Operator** an operator that offered more than 10 trips
- **Operator** a company that offers trips
- **Passenger** someone that travels
- **Ticket** a passenger pass
- **Traveler** someone who books a trip
- **Trip** a journey with flight and optionally staying nights
- **VIP Traveler** a traveler that already booked more than 2 trips

## Processes

- Notify **Trip** offer to every **VIP Traveler** by email
- Publish **Trip** offer on the web
- Ask for **Booking** availability to the **Operator** before confirm
- Charge **Booking** price to the **Traveler** before confirm
- Notify **Booking** confirmation to the **Operator**
- Notify **Booking** annulation to the **Operator**
- Refund **Booking** price to the **Traveler** after annulation
- Notify **Trip** cancellation to any **Traveler** by email
- Refund **Booking** price to the **Traveler** after cancellation
- Send **Trip** management **Fee** to **Operator**
- Mark a **Traveler** as a **VIP Traveler**
- Mark an **Operator** as **Loyal Operator**

## Rules

- The first 10 trips offered by an operator are charged 1% of what travelers finally paid
- Next trips are charged 0.5% of what travelers finally paid to the operator
- Bookings made before public offer have a 10 % discount
- Travelers can annulate bookings as whole
- Travelers bookings annulations are charged based on time to launch
- Any traveler can book tickets up to 4 passengers per trip
- VIP travelers can book tickets up to 6 passengers per trip
- Any traveler with more than 2 booked trips is considered a VIP
- Operators can cancel trips and refund full payments to travelers
- Operators are charged 50% of usual fees when canceling a trip
- Loyal Operators are not charged on the trip cancellation
- All payments and refunds will me managed by the agency

## ✒️ Diagrams

### 1️⃣ Context diagram

> [_More info on Level 1 of C4 diagram model_](https://c4model.com/#SystemContextDiagram)

#### [⌨️ See the context diagram textual definition with DSL](https://github.com/AstroBookings/.github/wiki/requirements/context.diagram.dsl)

#### [🖥️ Full view of the context diagram](https://github.com/AstroBookings/.github/wiki/requirements/AstroBookings-SystemContext.png)

![Context image](https://github.com/AstroBookings/.github/wiki/requirements/AstroBookings-SystemContext.png)

### ➡️ Events flow

Domain events will be ordered in a timeline.
Connected with actors.

> 🚧 To be done...
