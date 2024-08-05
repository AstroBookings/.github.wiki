# Use Cases for AstroBookings

## Actors

- Supplier
- Customer
- Financial Employee
- IT Employee
- Visitor

## Use Cases

### Register Supplier

**Actors**: Supplier
**Description**: A supplier registers to the AstroBookings platform to offer rocket launches.
**Preconditions**: None
**Normal flow**:

1. Supplier visits the registration page.
2. Supplier fills out the registration form with necessary details.
3. Supplier submits the form.
4. System verifies the information and creates a supplier account.
5. Supplier receives a confirmation email.
   **Postconditions**: Supplier account is created and confirmed.

### Register Customer

**Actors**: Customer
**Description**: A customer registers to the AstroBookings platform to book rocket launches.
**Preconditions**: None
**Normal flow**:

1. Customer visits the registration page.
2. Customer fills out the registration form with necessary details.
3. Customer submits the form.
4. System verifies the information and creates a customer account.
5. Customer receives a confirmation email.
   **Postconditions**: Customer account is created and confirmed.

### Create Launch Offer

**Actors**: Supplier
**Description**: A supplier creates a launch offer for a scheduled rocket launch.
**Preconditions**: Supplier must be logged in.
**Normal flow**:

1. Supplier logs into the platform.
2. Supplier navigates to the create launch offer page.
3. Supplier enters details for the launch offer (rocket details, capacity, destination, date, price per seat).
4. Supplier submits the form.
5. System saves the launch offer and makes it available for booking.
   **Postconditions**: Launch offer is created and available for booking.

### Book Seats

**Actors**: Customer
**Description**: A customer books seats on a scheduled rocket launch.
**Preconditions**: Customer must be logged in.
**Normal flow**:

1. Customer logs into the platform.
2. Customer navigates to the available launches page.
3. Customer selects a launch and enters booking details (number of seats, passenger information).
4. Customer confirms the booking and provides payment details.
5. System processes the payment and confirms the booking.
6. Customer receives a booking confirmation email.
   **Postconditions**: Booking is confirmed and seats are reserved.

### Cancel Booking

**Actors**: Customer
**Description**: A customer cancels their booking and receives a refund according to the conditions of the launch offer.
**Preconditions**: Booking must be confirmed.
**Normal flow**:

1. Customer logs into the platform.
2. Customer navigates to their bookings page.
3. Customer selects a booking to cancel.
4. Customer confirms the cancellation.
5. System processes the cancellation and calculates the refund amount.
6. Refund is issued to the customer.
7. Customer receives a cancellation confirmation email.
   **Postconditions**: Booking is canceled and refund is processed.

### View Booking Status

**Actors**: Customer, Supplier, Financial Employee
**Description**: View the status of bookings and launches.
**Preconditions**: Must be logged in.
**Normal flow**:

1. User logs into the platform.
2. User navigates to the booking status page.
3. User views the status of bookings and launches.
   **Postconditions**: Booking and launch status are displayed.

### Manage Invoices

**Actors**: Financial Employee
**Description**: Manage invoices for bookings and launches.
**Preconditions**: Must be logged in.
**Normal flow**:

1. Financial Employee logs into the platform.
2. Financial Employee navigates to the invoices page.
3. Financial Employee views, updates, and issues invoices.
4. Invoices are sent to the respective recipients.
   **Postconditions**: Invoices are managed and sent.

### Send Notifications

**Actors**: IT Employee
**Description**: Manage the notifications system for pending emails to customers and suppliers.
**Preconditions**: Must be logged in.
**Normal flow**:

1. IT Employee logs into the platform.
2. IT Employee navigates to the notifications page.
3. IT Employee checks for pending emails.
4. IT Employee sends notifications.
   **Postconditions**: Notifications are sent to customers and suppliers.

### View Launch Offers

**Actors**: Visitor, Customer
**Description**: View available launch offers and details.
**Preconditions**: None
**Normal flow**:

1. User visits the platform.
2. User navigates to the launch offers page.
3. User views the details of available launch offers.
   **Postconditions**: Launch offers are displayed.

### Notify VIP Customers

**Actors**: System
**Description**: Automatically notify VIP customers about new launch offers.
**Preconditions**: New launch offer is created.
**Normal flow**:

1. Supplier creates a new launch offer.
2. System identifies VIP customers.
3. System sends email notifications to VIP customers with a link to the launch booking page.
   **Postconditions**: VIP customers are notified.

### Issue Refunds

**Actors**: Financial Employee
**Description**: Issue refunds to customers for canceled bookings.
**Preconditions**: Booking is canceled.
**Normal flow**:

1. Financial Employee logs into the platform.
2. Financial Employee navigates to the refunds page.
3. Financial Employee processes the refund.
4. System issues the refund to the customer.
5. Customer receives a refund confirmation email.
   **Postconditions**: Refund is issued.

### Generate Pro-forma Invoices

**Actors**: System
**Description**: Automatically generate pro-forma invoices for suppliers after a launch takes place.
**Preconditions**: Launch has taken place.
**Normal flow**:

1. System identifies completed launches.
2. System generates pro-forma invoices with the amount collected and fees for the supplier.
3. System sends the pro-forma invoices to the suppliers.
   **Postconditions**: Pro-forma invoices are generated and sent to suppliers.

### Manage Payment Methods

**Actors**: Customer, Supplier
**Description**: Manage payment methods for bookings and platform fees.
**Preconditions**: Must be logged in.
**Normal flow**:

1. User logs into the platform.
2. User navigates to the payment methods page.
3. User adds, updates, or deletes payment methods.
   **Postconditions**: Payment methods are managed.

### Handle Launch Cancellations

**Actors**: System
**Description**: Automatically handle the cancellation of launches if 20% of seats are not filled 3 months before the launch date.
**Preconditions**: Less than 20% of seats are filled 3 months before launch date.
**Normal flow**:

1. System checks the status of seat bookings for upcoming launches.
2. System identifies launches with less than 20% seats filled.
3. System cancels the identified launches.
4. System issues refunds to customers.
5. System charges suppliers $1000 for each booking sold for operative costs.
6. System notifies customers and suppliers of the cancellation.
   **Postconditions**: Launches are canceled, refunds issued, and suppliers charged.

## User Stories

### Register as a Supplier

As a `supplier`, I want to `register on the platform`, so that `I can offer rocket launch tickets`.

**Acceptance criteria**:

1. Supplier can access the registration page.
2. Supplier can fill out and submit the registration form.
3. Supplier receives a confirmation email upon successful registration.

### Book a Seat

As a `customer`, I want to `book a seat on a rocket launch`, so that `I can experience space travel`.

**Acceptance criteria**:

1. Customer can view available launches.
2. Customer can select a launch and enter booking details.
3. Customer can confirm the booking and provide payment information.
4. Customer receives a booking confirmation email.

### Cancel a Booking

As a `customer`, I want to `cancel my booking`, so that `I can get a refund according to the cancellation policy`.

**Acceptance criteria**:

1. Customer can view their bookings.
2. Customer can select a booking to cancel.
3. Customer can confirm the cancellation.
4. Customer receives a cancellation confirmation email.
5. Refund is processed according to the cancellation policy.

### View Invoices

As a `financial employee`, I want to `view and manage invoices`, so that `I can handle payments and refunds`.

**Acceptance criteria**:

1. Financial employee can view a list of invoices.
2. Financial employee can update invoice status.
3. Financial employee can issue invoices to customers and suppliers.
4. Invoices are sent to the respective recipients.

### Manage Notifications

As an `IT employee`, I want to `manage the notifications system`, so that `I can ensure pending emails are sent to customers and suppliers`.

**Acceptance criteria**:

1. IT employee can view pending notifications.
2. IT employee can send notifications.
3. Customers and suppliers receive notifications.

### VIP Customer Notification

As a `system`, I want to `notify VIP customers about new launch offers`, so that `they have the opportunity to book seats early`.

**Acceptance criteria**:

1. System identifies VIP customers.
2. System sends email notifications to VIP customers with a link to the launch booking page.
