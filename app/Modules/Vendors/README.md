# Vendors Module

Handles vendor profiles and their association to a User account.

A User becomes a vendor by creating a Vendor profile. One User can have one Vendor profile.

## Responsibilities
- Vendor profile creation and management
- Vendor public page (listings, locations, reviews)
- Review aggregation (overall rating displayed on vendor profile)
- Vendor responses to reviews

## Reviews

Reviews are created by shoppers after a Conversation is marked as completed. Each review
is tied to a specific Conversation (and therefore a specific Listing transaction).

A review has three parts:
- **Shopping experience rating** — 1 to 5 stars
- **Produce quality rating** — 1 to 5 stars
- **Written comment** — optional free text

Reviews are displayed on both the vendor's public profile (aggregated) and the individual
listing page.

Vendors may post a single written response to any review left on their profile.

Review removal/contestation by vendors is a planned future feature.

## Key Relationships
- A Vendor belongs to a User (one-to-one)
- A Vendor has many Listings
- A Vendor has many Locations
- A Vendor has many Reviews (through Conversations)
