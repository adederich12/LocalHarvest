# Messages Module

Handles conversations between shoppers and vendors, scoped to a specific listing purchase.

Each Conversation represents a single purchase transaction — a shopper expressing interest in
a specific listing. If a shopper wants to buy from the same vendor again later, a new
Conversation is opened. This keeps purchase history clean and ties reviews to specific
transactions.

## Conversation Flow

1. Shopper expresses interest in a listing ("I'd like 2 lb of tomatoes")
2. Vendor confirms availability or declines
3. Both parties exchange messages to arrange pickup details
4. Either party marks the conversation as **Completed** once the pickup has happened
5. Shopper is prompted to leave a review of the vendor for that transaction

## Statuses

- `pending` — shopper has sent an inquiry, awaiting vendor response
- `confirmed` — vendor has confirmed availability
- `declined` — vendor has declined (out of stock, unavailable, etc.)
- `completed` — pickup has occurred; marked by either party

## Responsibilities
- Inquiry creation by shopper
- Vendor confirmation or decline
- Threaded messaging within a conversation
- Completed state management (either party can mark complete)
- Post-completion review prompt for shopper
- Email notifications for new messages and status changes (SMS is a planned future enhancement)

## Key Relationships
- A Conversation belongs to a Listing
- A Conversation has two Users: a shopper and a vendor
- A Conversation has many Messages
- A Conversation has one Review (optional, created after completion)
