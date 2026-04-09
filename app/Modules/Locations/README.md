# Locations Module

Handles vendor locations and their schedules.

A Vendor can have multiple Locations (e.g. different farmers markets or stalls).
Each Location has its own Schedule defining when the vendor is available there.

## Responsibilities
- Location creation and management (address, coordinates for map)
- Schedule setup per location (days, hours, recurring or one-off)
- Availability status per location
- Integration with Search module for map-based discovery

## Key Relationships
- A Location belongs to a Vendor
- A Location has many ScheduleEntries
