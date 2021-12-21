/*
 * Astro Bookings models
 * - Context
*/
workspace "Astro Bookings" "Domain model for Astro Bookings software system" {

    model {
        traveller = person "Traveller User" "A person who book or cancel trips." "Traveller"
        // tripsProvider = person "tripsProvider Company" "A company that offers trips." "Provider"

        providerAPI = softwaresystem "Trips Provider API" "An API to comunicate with a provider of trips" "Existing System"

        email = softwaresystem "E-mail System" "An SaaS email provider." "Existing System"

        enterprise "Astro Bookings Corporation"  {
            abStaff = person "AstroBookings Staff" "An employee of AstroBookings" "ABstaff"
            astroBookingsSystem = softwaresystem "Astro bookings System" "Allows providers offers trips, and travellers book them."
        }

        # relationships between people and software systems
        abStaff -> astroBookingsSystem "Register providers and send invoices"
        traveller -> astroBookingsSystem "Book or cancel trips"
        // tripsProvider -> providerAPI "Operates its system"
        astroBookingsSystem -> providerAPI "Notifies bookings, cancellations, and invoices"
        astroBookingsSystem -> email "Sends e-mail using"
        providerAPI -> astroBookingsSystem "Offers and notify sucessful or cancelled trips"
        email -> traveller "Notifications about trip status"
        // email -> tripsProvider "Invoices"
    }

    views {

        systemcontext astroBookingsSystem "SystemContext" {
            include *
            animation {
                astroBookingsSystem
                traveller
                tripsProvider
                providerAPI
                email
            }
            autoLayout
        }

        styles {
            element "Person" {
                color #ffffff
                fontSize 22
                shape Person
            }
            element "Traveller" {
                background #3fb950
            }
            element "Provider" {
                background #08427b
            }
            element "ABstaff" {
                background #58a6ff
            }
            element "Software System" {
                background #a371f7
                color #ffffff
            }
            element "Existing System" {
                background #999999
                color #ffffff
            }
        }
    }
}