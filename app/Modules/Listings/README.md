# Listings Module

Handles produce/goods listings created by vendors.

A Listing belongs to a Vendor. It represents a single item or product a vendor is offering.
Listings are designed to be reused across seasons — vendors restock and update existing listings
rather than creating new ones each time, encouraging higher-quality, detailed listings.

## Responsibilities
- Listing creation, editing, and deletion
- Categories and tags
- Listing photos
- Inventory tracking (quantity available + unit type)
- Restock workflow — vendor updates inventory on an existing listing
- "Notify me when restocked" — shoppers can register interest in an out-of-stock listing
- Auto-notify waitlisted shoppers (by email) when vendor restocks
- Vendor can view how many shoppers are waiting on a listing (demand signal)

## Inventory

Each listing has a quantity and a unit type. Unit types are drawn from a predefined list,
with an option for a custom label:

- Each (ea)
- Pound (lb)
- Ounce (oz)
- Kilogram (kg)
- Gram (g)
- Bundle
- Dozen
- Bushel
- Bag
- Custom (free-text label entered by vendor)

When inventory reaches zero, the listing remains visible but displays a "likely out of stock"
indicator. Shoppers can still click "Notify me when restocked" — they will be notified by email
when the vendor restocks. SMS notification is a planned future enhancement.

## Key Relationships
- A Listing belongs to a Vendor
- A Listing has many Conversations (via Messages module)
- A Listing has many Reviews (via Vendors module)
- A Listing has many RestockNotifications (shoppers waiting to be notified)
