# User Stories for AstroBookings

## User Stories

### Register as a Supplier

As a `supplier`, I want to `register on the platform`, so that `I can offer rocket launch tickets`.

**Acceptance criteria**:

1. Supplier can access the registration page.
2. Supplier can fill out and submit the registration form.
3. Supplier receives a confirmation email upon successful registration.

### Register as a Customer

As a `customer`, I want to `register on the platform`, so that `I can book rocket launch tickets`.

**Acceptance criteria**:

1. Customer can access the registration page.
2. Customer can fill out and submit the registration form.
3. Customer receives a confirmation email upon successful registration.

### Create a Launch Offer

As a `supplier`, I want to `create a launch offer`, so that `I can make my rocket launch available for booking`.

**Acceptance criteria**:

1. Supplier can access the create launch offer page.
2. Supplier can enter details such as rocket details, capacity, destination, date, and price per seat.
3. Supplier can submit the launch offer.
4. Launch offer is saved and made available for booking.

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

### View Booking Status

As a `customer`, I want to `view the status of my bookings`, so that `I can keep track of my upcoming trips`.

**Acceptance criteria**:

1. Customer can view a list of their bookings.
2. Customer can see details such as launch date, destination, and payment status.

### View Launch Status

As a `supplier`, I want to `view the status of my launches`, so that `I can track bookings and payments`.

**Acceptance criteria**:

1. Supplier can view a list of their launches.
2. Supplier can see details such as passenger list, booking status, and amount of money collected.

### Manage Invoices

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

### View Launch Offers

As a `visitor`, I want to `view available launch offers`, so that `I can see what trips are available`.

**Acceptance criteria**:

1. Visitor can access the launch offers page.
2. Visitor can view details of available launches such as destination, date, and price per seat.

### VIP Customer Notification

As a `system`, I want to `notify VIP customers about new launch offers`, so that `they have the opportunity to book seats early`.

**Acceptance criteria**:

1. System identifies VIP customers.
2. System sends email notifications to VIP customers with a link to the launch booking page.

### Generate Pro-forma Invoices

As a `system`, I want to `generate pro-forma invoices for suppliers after a launch takes place`, so that `suppliers can issue us the corresponding invoice`.

**Acceptance criteria**:

1. System identifies completed launches.
2. System generates pro-forma invoices with the amount collected and fees for the supplier.
3. System sends the pro-forma invoices to the suppliers.

### Handle Launch Cancellations

As a `system`, I want to `handle the cancellation of launches if 20% of seats are not filled 3 months before the launch date`, so that `customers are refunded and suppliers are charged for operative costs`.

**Acceptance criteria**:

1. System checks the status of seat bookings for upcoming launches.
2. System identifies launches with less than 20% seats filled.
3. System cancels the identified launches.
4. System issues refunds to customers.
5. System charges suppliers $1000 for each booking sold for operative costs.
6. System notifies customers and suppliers of the cancellation.

### Manage Payment Methods

As a `customer` or `supplier`, I want to `manage my payment methods`, so that `I can update my payment information as needed`.

**Acceptance criteria**:

1. User can add a new payment method (credit card or bank account).
2. User can update existing payment methods.
3. User can delete payment methods.
4. Payment methods are securely stored and can be used for transactions.

### Inform Suppliers of Bookings and Cancellations

As a `supplier`, I want to `receive notifications about bookings and cancellations`, so that `I can stay informed about the status of my launches`.

**Acceptance criteria**:

1. Supplier receives email notifications for each booking made.
2. Supplier receives email notifications for each cancellation.
3. Supplier can view a list of bookings and cancellations on the platform.

### Inform Customers of Launch Status

As a `customer`, I want to `receive notifications about the status of my launches`, so that `I am informed of any delays or cancellations`.

**Acceptance criteria**:

1. Customer receives email notifications for any status change in their bookings (e.g., delays, cancellations).
2. Customer can view the status of their bookings on the platform.

### Handle Refunds for Cancellations

As a `financial employee`, I want to `process refunds for canceled bookings`, so that `customers receive their money back according to the policy`.

**Acceptance criteria**:

1. Financial employee can view a list of canceled bookings.
2. Financial employee can process refunds based on the cancellation date.
3. Refunds are issued to the customers.
4. Customers receive a refund confirmation email.

### Charge Suppliers Platform Fees

As a `system`, I want to `charge suppliers a fee for using the platform`, so that `we can collect our service fees`.

**Acceptance criteria**:

1. System calculates the platform fee based on the total cost of the launch.
2. System generates an invoice for the platform fee.
3. Invoice is sent to the supplier.
4. Fee is reduced to 0.8% after 2 successful launches.

### Showcase Upcoming Launches

As a `visitor`, I want to `see the next rocket launches with available seats`, so that `I can book a trip`.

**Acceptance criteria**:

1. Visitor can view a list of upcoming launches.
2. Launches are displayed with details such as destination, date, and price per seat.
3. Visitor can click on a launch to view more details and book seats.
