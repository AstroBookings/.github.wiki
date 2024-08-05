# Domain Model for AstroBookings

## Entities

- `Supplier`: Represents a company that offers rocket launches.
- `Customer`: Represents a person who books seats on rocket launches.
- `Rocket`: Represents a rocket that a supplier offers for launches.
- `Launch`: Represents a scheduled rocket launch.
- `Booking`: Represents a customer's booking for a seat on a launch.
- `Invoice`: Represents an invoice for a booking or a pro-forma invoice for a launch.
- `Employee`: Represents an employee of AstroBookings (Financial or IT).
- `PaymentMethod`: Represents a payment method provided by a customer or supplier.

## Relationships

- `Supplier` _offers_ `Rocket`: (1 - N)
- `Rocket` _has_ `Launch`: (1 - N)
- `Launch` _has_ `Booking`: (1 - N)
- `Customer` _makes_ `Booking`: (1 - N)
- `Booking` _generates_ `Invoice`: (1 - 1)
- `Supplier` _issues_ `Invoice`: (1 - N)
- `Customer` _provides_ `PaymentMethod`: (1 - N)
- `Supplier` _provides_ `PaymentMethod`: (1 - N)
- `Invoice` _has_ `PaymentRecord`: (1 - N)

## Attributes

### Supplier

- `*supplierId`: UUID
- `*name`: String
- `*email`: String
- `*phone`: String
- `*address`: String

### Customer

- `*customerId`: UUID
- `*name`: String
- `*email`: String
- `*phone`: String
- `*isVIP`: Boolean

### Rocket

- `*rocketId`: UUID
- `*name`: String
- `*capacity`: Integer
- `*destinationRange`: String [LEO, ISS, Moon, Mars]

### Launch

- `*launchId`: UUID
- `*rocketId`: UUID
- `*spaceport`: String
- `*destination`: String [LEO, ISS, Moon, Mars]
- `*launchDate`: DateTime
- `*pricePerSeat`: Decimal
- `*status`: String [Scheduled, Delayed, Aborted, Completed]

### Booking

- `*bookingId`: UUID
- `*launchId`: UUID
- `*customerId`: UUID
- `*seatsBooked`: Integer (1-6)
- `*totalCost`: Decimal
- `*status`: String [Confirmed, Canceled]

### Invoice

- `*invoiceId`: UUID
- `*bookingId`: UUID (nullable)
- `*launchId`: UUID (nullable)
- `*issueDate`: DateTime
- `*amount`: Decimal
- `*status`: String [Pending, Paid, Refunded]
- `*recipient`: String
- `*issuer`: String
- `*uniqueNumber`: String

### Employee

- `*employeeId`: UUID
- `*name`: String
- `*email`: String
- `*role`: String [Financial, IT]

### PaymentMethod

- `*paymentMethodId`: UUID
- `*userId`: UUID
- `*type`: String [Credit Card, Bank Account]
- `*details`: String

### PaymentRecord

- `*paymentRecordId`: UUID
- `*invoiceId`: UUID
- `*date`: DateTime
- `*amount`: Decimal
- `*status`: String [Paid, Refunded]

## Mermaid Diagram Code

```mermaid
erDiagram
    SUPPLIER {
        UUID supplierId
        string name
        string email
        string phone
        string address
    }
    CUSTOMER {
        UUID customerId
        string name
        string email
        string phone
        boolean isVIP
    }
    ROCKET {
        UUID rocketId
        string name
        int capacity
        string destinationRange
    }
    LAUNCH {
        UUID launchId
        UUID rocketId
        string spaceport
        string destination
        DateTime launchDate
        Decimal pricePerSeat
        string status
    }
    BOOKING {
        UUID bookingId
        UUID launchId
        UUID customerId
        int seatsBooked
        Decimal totalCost
        string status
    }
    INVOICE {
        UUID invoiceId
        UUID bookingId
        UUID launchId
        DateTime issueDate
        Decimal amount
        string status
        string recipient
        string issuer
        string uniqueNumber
    }
    EMPLOYEE {
        UUID employeeId
        string name
        string email
        string role
    }
    PAYMENTMETHOD {
        UUID paymentMethodId
        UUID userId
        string type
        string details
    }
    PAYMENTRECORD {
        UUID paymentRecordId
        UUID invoiceId
        DateTime date
        Decimal amount
        string status
    }

    SUPPLIER ||--o{ ROCKET : "offers"
    ROCKET ||--o{ LAUNCH : "has"
    LAUNCH ||--o{ BOOKING : "has"
    CUSTOMER ||--o{ BOOKING : "makes"
    BOOKING ||--|| INVOICE : "generates"
    SUPPLIER ||--o{ INVOICE : "issues"
    CUSTOMER ||--o{ PAYMENTMETHOD : "provides"
    SUPPLIER ||--o{ PAYMENTMETHOD : "provides"
    INVOICE ||--o{ PAYMENTRECORD : "has"
```
