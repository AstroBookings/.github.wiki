/*
 * Astro Bookings models
 * - Context
 * https://structurizr.com/workspace/71367/dsl
*/
workspace "Astro Bookings" "Architecture diagrams for Astro Bookings software system" {

    model {
        traveler = person "Traveler" "Someone who books a trip." "Traveler"
        operator = person "Operator" "A company that offers trips." "Operator"

        operatorAPI = softwaresystem "Operator API" "An API to comunicate with an Operator" "OperatorAPI"

        email = softwaresystem "E-mail System" "A SaaS email provider." "External System"
        payments = softwaresystem "Payment Gateway" "A SaaS payments provider." "External System"

        enterprise "Astro Bookings Corporation"  {
            abStaff = person "AstroBookings Staff" "An employee of AstroBookings" "ABstaff"
            astroBookingsSystem = softwaresystem "Astro Bookings System" "Allows providers offers trips, and travelers book them." {
                webSpa = container "Web SPA" "Provides all of the functionality to travelers and staff via their web browser." "Angular" "SPA"
                restApi = container "REST API" "Provides data transfer capabilities through JSON/HTTPS API." "Nest Express" "API"
                commandsService = container "Commands service" "Service to process commands received as subscription events." "Nest Express" "Service"
                messageQueue = container "Message queue" "Asynchronous message queue for events communication." "Rabbit MQ" "External System"
                transactionalDatabase = container "Transactional DataBase" "Stores users, trip offers, bookings and payments records." "SQL" "Database"
                informationalDatabase = container "Informational DataBase" "Stores read only data for published offers, trip and booking status." "MongoDB" "Database"
            }
        }

        # relationships between people and software systems
        operator -> astroBookingsSystem "Register, offer and cancel trips"
        abStaff -> astroBookingsSystem "Promote offers, charge trips, manage whole system"
        traveler -> astroBookingsSystem "Confirm or annulate trip booking"
        astroBookingsSystem -> operatorAPI "Notifies bookings and traveler annulations"
        astroBookingsSystem -> email "Sends e-mail using"
        astroBookingsSystem -> payments "Charge and refund bookings"
        email -> traveler "Notifications about trip status"
        email -> operator "Invoices of trips fees"
        webSpa -> restApi "Get posts, offers, bookings and payments"
        restApi -> messageQueue "Publishes commands"
        restApi -> informationalDatabase "Retrieves data for queries"
        messageQueue -> commandsService "Subscribe to events"
        commandsService -> messageQueue "Publishes more commands"
        commandsService -> transactionalDatabase "Data Transactions"
        commandsService -> informationalDatabase "Consolidated information"
        commandsService -> operatorAPI "Notifies bookings, cancellations, and invoices"
        commandsService -> email "Sends e-mail using"
        commandsService -> payments "Charge and refund bookings"
    }

    views {

     systemlandscape "SystemLandscape" {
            include *
            autoLayout
        }

        systemcontext astroBookingsSystem "SystemContext" {
            include *
            animation {
                astroBookingsSystem
                traveler
                operator
                operatorAPI
                email
                payments
            }

        }

        container astroBookingsSystem "Containers" {
            include *
            animation {
                webSpa
                restApi
                commandsService
                messageQueue
                transactionalDatabase
                informationalDatabase
            }
            autoLayout
        }


     styles {
            element "Person" {
                color #ffffff
                fontSize 22
                shape Person
            }
            element "ABstaff" {
                background #a371f7
            }
            element "Software System" {
                background #a371f7
                color #ffffff
            }
            element "Traveler" {
                background #db6d28
                color #ffffff
            }
            element "Operator" {
                background #db6d28
                color #ffffff
            }
            element "OperatorAPI" {
                background #db6d28
                color #ffffff
            }
            element "External System" {
                background #db6d28
                color #ffffff
            }
            element "SPA" {
                background #f85149
                color #ffffff
            }
            element "API" {
                background #58a6ff
                color #ffffff
            }
            element "Service" {
                background #a371f7
                color #ffffff
            }
            element "Database" {
                background #3fb950
                color #ffffff
            }
        }
    }
}
