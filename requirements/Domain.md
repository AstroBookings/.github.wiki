# Domain

> Travelers book tickets for trips offered

## Concepts

- Trip
- Ticket
- Traveller
- VIP Traveller
- Provider
- Loyal Provider
- Flight only
- Flight with hotel stay

## Events

- Ticket booked
- Ticket cancelled
- Trip offered
- Trip cancelled
- Affiliated approved
- Traveller registered
- Trip charged
- Traveller upgraded to VIP

## Processes

- Publish offer on web
- Notify offer to VIP by email
- Notify every booking to provider
- Notify every cancellation to provider
- Notify trip cancellation to traveller
- Send trip invoice to provider
- Mark a Traveller as VIP
- Mark a Provider as Loyal
- Approve a provider
- Reject a provider

## Rules

- First 10 trips are charged 10% of traveller cost to the provider
- Next trips are charged 5% of traveller cost to the loyal provider
- Travellers ticket cancellation are charged based on time to launch
- Any traveller can book up to 4 tickets per trip
- VIP travellers can book up to 6 tickets per trip
- Any traveller with more than 2 tickets is considered a VIP
