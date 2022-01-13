/*
 * Astro Bookings models
 * - Context
 * https://structurizr.com/workspace/71367/dsl
*/
workspace "Astro Bookings" "Domain model for Astro Bookings software system" {

    model {
        traveler = person "Traveler" "Someone who books a trip." "Traveler"
        operator = person "Operator" "A company that offers trips." "Operator"

        operatorAPI = softwaresystem "Operator API" "An API to comunicate with an Operator" "OperatorAPI"

        email = softwaresystem "E-mail System" "A SaaS email provider." "External System"
        payments = softwaresystem "Payment Gateway" "A SaaS payments provider." "External System"

        enterprise "Astro Bookings Corporation"  {
            abStaff = person "AstroBookings Staff" "An employee of AstroBookings" "ABstaff"
            astroBookingsSystem = softwaresystem "Astro Bookings System" "Allows providers offers trips, and travelers book them."
        }

        # relationships between people and software systems
        operator -> astroBookingsSystem "Register"
        abStaff -> astroBookingsSystem "Promote offers, charge trips, manage whole system"
        traveler -> astroBookingsSystem "Confirm or annulate trip booking"
        astroBookingsSystem -> operatorAPI "Notifies bookings, cancelations, and invoices"
        astroBookingsSystem -> email "Sends e-mail using"
        astroBookingsSystem -> payments "Charge and refund bookings"
        operatorAPI -> astroBookingsSystem "Offers and cancells trips"
        email -> traveler "Notifications about trip status"
        email -> operator "Invoices of trips fees"
    }

    views {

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
                background #3fb950
            }
            element "Operator" {
                background #f85149
            }
            element "OperatorAPI" {
                background #f85149
            }
            element "External System" {
                background #d29922
                color #ffffff
            }
        }
    }
}
