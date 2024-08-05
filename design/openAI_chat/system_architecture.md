# System Architecture for AstroBookings

## Components

- `Web Application`: A front-end application for customers and suppliers to interact with the platform.
- `API Service`: Backend service to handle requests from the web application and manage business logic.
- `Relational Database`: A PostgreSQL database to store relational data such as suppliers, launches, bookings, invoices, and employees.
- `NoSQL Database`: A MongoDB database to store non-relational data such as customer information and booking statuses.
- `Message Broker`: A message queue (e.g., RabbitMQ) to handle asynchronous tasks such as email notifications.
- `Notification Service`: A service to manage and send notifications (emails) to customers and suppliers.
- `Job Scheduler`: A service to schedule and execute periodic tasks such as email notifications and data reconciliation.
- `External Payment Service`: An external service to handle payment processing.

## Architecture Overview

AstroBookings is built using a microservices architecture to ensure scalability, reliability, and maintainability. The system is composed of several interconnected components that handle different aspects of the platform.

### Components and Their Relationships

#### Web Application

- **Description**: Front-end application built with the latest version of Angular.
- **Relationships**:
  - Communicates with the `API Service` via HTTP requests.
  - Allows `Customers` and `Suppliers` to interact with the platform.

#### API Service

- **Description**: Backend service built with Nest.js to handle business logic and data management.
- **Relationships**:
  - Interacts with the `Relational Database` (PostgreSQL) and the `NoSQL Database` (MongoDB).
  - Sends messages to the `Message Broker` for asynchronous tasks.
  - Communicates with the `External Payment Service` for payment processing.
  - Provides endpoints for the `Web Application`.

#### Relational Database

- **Description**: PostgreSQL database to store structured data.
- **Relationships**:
  - Managed by the `API Service` for CRUD operations.
  - Stores data related to `Suppliers`, `Launches`, `Bookings`, `Invoices`, and `Employees`.

#### NoSQL Database

- **Description**: MongoDB database to store unstructured data.
- **Relationships**:
  - Managed by the `API Service` for CRUD operations.
  - Stores data related to `Customers`, `Bookings`, and booking statuses.

#### Message Broker

- **Description**: RabbitMQ to handle asynchronous tasks.
- **Relationships**:
  - Receives messages from the `API Service`.
  - Sends messages to the `Notification Service` for email notifications.
  - Used by the `Job Scheduler` for scheduled tasks.

#### Notification Service

- **Description**: Service to manage and send notifications.
- **Relationships**:
  - Receives messages from the `Message Broker`.
  - Sends email notifications to `Customers` and `Suppliers`.

#### Job Scheduler

- **Description**: Service to schedule and execute periodic tasks.
- **Relationships**:
  - Interacts with the `Message Broker` for task scheduling.
  - Manages periodic tasks such as sending notifications and reconciling data.

#### External Payment Service

- **Description**: Service to handle payment processing.
- **Relationships**:
  - Communicates with the `API Service` for payment transactions.

## Interfaces and Their Relationships

```mermaid
graph TD
  Web_Application -->|HTTP| API_Service
  API_Service -->|JDBC| Relational_Database
  API_Service -->|HTTP| NoSQL_Database
  API_Service -->|AMQP| Message_Broker
  API_Service -->|HTTP| External_Payment_Service
  Message_Broker -->|AMQP| Notification_Service
  Message_Broker -->|AMQP| Job_Scheduler
```
