# Astro Bookings domain model

> Travellers book tickets for offered trips

Starting with the [letters with requirements](https://github.com/AstroBookings/.github/wiki/Requirements) received from Astro Bookings department managers, we performed an online event storm with all of them.

After that meeting we could distilled this **problem space**.

## Events

- Ticket booked
- Ticket cancelled
- Trip offered
- Trip cancelled
- Affiliated approved
- Traveller registered
- Trip charged
- Traveller upgraded to VIP

## Concepts

- Trip
- Ticket
- Traveller
- VIP Traveller
- Provider
- Loyal Provider
- Flight only
- Flight with a hotel stay

## Processes

- Publish offer on the web
- Notify offer to VIP by email
- Notify every booking to the provider
- Notify every cancellation to the provider
- Notify trip cancellation to the traveller by email
- Send trip invoice to provider
- Mark a traveller as VIP
- Mark a provider as Loyal
- Approve a provider
- Reject a provider

## Rules

- The first 10 trips are charged 10% of what travellers paid to the provider
- Next trips are charged 5% of what travellers paid to the provider
- Travellers ticket cancellations are charged based on time to launch
- Any traveller can book up to 4 tickets per trip
- VIP travellers can book up to 6 tickets per trip
- Any traveller with more than 2 tickets is considered a VIP

## Diagrams

### Context

> [_More info on Level 1 of C4 diagram model_](https://c4model.com/#SystemContextDiagram)

#### [Context diagram textual definition with DSL](https://github.com/AstroBookings/.github/wiki/requirements/context.diagram.dsl)

![Context image](https://github.com/AstroBookings/.github/wiki/requirements/AstroBookings-SystemContext.png)

### Events flow

Domain events ordered in a time line.
Connected with actors.

> 🚧 To be done...
