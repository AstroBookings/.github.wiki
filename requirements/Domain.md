# Astro Bookings domain model

> Travelers book tickets for the trips offered

Starting with the [letters with requirements](https://github.com/AstroBookings/.github/wiki/Requirements) received from Astro Bookings department managers, we performed an online event storm with all of them.

After that meeting, we could distil the **problem space** as lists of knowledge items.

## Events

- Ticket booked
- Ticket cancelled
- Trip offered
- Trip cancelled
- Affiliated approved
- Traveler registered
- Trip charged
- Traveler upgraded to VIP

## Concepts

- Trip
- Ticket
- Traveler
- VIP Traveler
- Provider
- Loyal Provider
- Flight only
- Flight with a hotel stay

## Processes

- Publish offer on the web
- Notify offer to VIP by email
- Notify every booking to the provider
- Notify every cancellation to the provider
- Notify trip cancellation to the traveler by email
- Send trip invoice to provider
- Mark a traveler as VIP
- Mark a provider as Loyal
- Approve a provider
- Reject a provider

## Rules

- The first 10 trips are charged 10% of what travelers paid to the provider
- Next trips are charged 5% of what travelers paid to the provider
- Travelers ticket cancellations are charged based on time to launch
- Any traveler can book up to 4 tickets per trip
- VIP travelers can book up to 6 tickets per trip
- Any traveler with more than 2 tickets is considered a VIP

## ✒️ Diagrams

### 1️⃣ Context diagram

> [_More info on Level 1 of C4 diagram model_](https://c4model.com/#SystemContextDiagram)

#### [⌨️ See the context diagram textual definition with DSL](https://github.com/AstroBookings/.github/wiki/requirements/context.diagram.dsl)

![Context image](https://github.com/AstroBookings/.github/wiki/requirements/AstroBookings-SystemContext.png)

### ➡️ Events flow

Domain events will be ordered in a timeline.
Connected with actors.

> 🚧 To be done...
