/*
 * Astro Bookings models
 * - Context
*/
workspace "Astro Bookings" "Domain model for Astro Bookings software system" {

    model {
        traveler = person "Traveler User" "Someone who books a trip." "Traveler"
        operator = person "Operator User" "A company that offers trips." "Operator"

        operatorAPI = softwaresystem "Trip Operator API" "An API to comunicate with a operator of trips" "OperatorAPI"

        email = softwaresystem "E-mail System" "An SaaS email provider." "External System"

        enterprise "Astro Bookings Corporation"  {
            abStaff = person "AstroBookings Staff" "An employee of AstroBookings" "ABstaff"
            astroBookingsSystem = softwaresystem "Astro Bookings System" "Allows providers offers trips, and travelers book them."
        }

        # relationships between people and software systems
        operator -> astroBookingsSystem "Register"
        abStaff -> astroBookingsSystem "Approves operators and send invoices"
        traveler -> astroBookingsSystem "Confirm or annulate trip booking"
        astroBookingsSystem -> operatorAPI "Notifies bookings, cancelations, and invoices"
        astroBookingsSystem -> email "Sends e-mail using"
        operatorAPI -> astroBookingsSystem "Offers and notifies cancelled trips"
        email -> traveler "Notifications about trip status"
        email -> operator "Invoices of trips"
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
            }

        }

        styles {
            element "Person" {
                color #ffffff
                fontSize 22
                shape Person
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
            element "ABstaff" {
                background #a371f7
            }
            element "Software System" {
                background #a371f7
                color #ffffff
            }
            element "External System" {
                background #999999
                color #ffffff
            }
        }
    }
}
