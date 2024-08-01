# 📐 What we want to build

> This documents represents **The Solution** we want to offer

## System Architecture

The system will be composed of several independent modules: web applications, API services, databases, and job schedulers.

### 🌐 Web Applications

The system will have three web applications:

- **Suppliers Portal**: A web application where suppliers can showcase their rockets and scheduled launches. They can create launch offers with a price per seat, and delay or cancel them. They can see the status of bookings and cancellations, the list of passengers, and the amount of money collected for each launch.

- **Financial Portal**: A web application where employees can see the status of bookings and launches to issue invoices and refunds to customers and suppliers. They can control payments status.

- **IT Portal**: A web application where IT operators can check the notifications status, user credentials, synchronization messages, and log entries.

- **Customers Portal**: A web application where customers can see the available launches and book seats. They can cancel their bookings and see any incidence of the launch. They will see invoices and refunds according to the conditions of contracting services.

### 👔 API Services

The system will have three API services:

- **Operations API**: An API for managing the relational data in the Postgres database used by suppliers and financial portals.

- **System API**: An API for storing core system info like notifications, user credentials, synchronization messages, and log entries with a simple web app for IT operators to check them.

- **Customers API**: An API for accessing a MongoDB database where read the information and write the changes for the customers web application.

### 🗂️ Databases

The system will have three databases:

- **Operations Database**: A Postgres relational database used by Admin API to store relational data used by suppliers and employees portals.

- **Customer Database**: A MongoDB documental database used by the Customers API to store customer data and operations.

- **System Database**: A MongoDB documental database used by the System API to store core system info like notifications, user credentials, synchronization messages, and log entries.

### 🧑‍🏭 Job Schedulers

- **System worker**: A job scheduler that uses former data to send emails to suppliers and customers, and to conciliate relational and NoSQL databases of any change.

## System diagram

```ascii
[🌐 Suppliers Portal]
  -> [👔 Operations API]
    -> [🗂️ Operations Database]
  -> [👔 System API]
    -> [🗂️ System Database]
[🌐 Financial Portal]
  -> [👔 Operations API]
    -> [🗂️ Operations Database]
  -> [👔 System API]
    -> [🗂️ System Database]
[🌐 IT Portal]
  -> [👔 System API]
    -> [🗂️ System Database]
[🌐 Customers Portal]
  -> [👔 Customers API]
    -> [🗂️ Customer Database]
  -> [👔 System API]
    -> [🗂️ System Database]
[🧑‍🏭 System worker]
  -> [🗂️ Operations Database]
  -> [🗂️ Customer Database]
  -> [🗂️ System Database]
```
