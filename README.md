# EventHive

EventHive is a PostgreSQL database for an event booking system. Organizers create
events, and users book one or more tickets for them. The queries show booking
history, events never booked, available tech events, and ticket revenue.

GitHub repository: https://github.com/Mahbubenvit/A3_eventhive

ERD: https://drive.google.com/file/d/181VZEJGMz-Pi53ZIDS7mzyckdZ0jkekQ/view?usp=sharing

Viva video: https://drive.google.com/file/d/1aeZ9skrRegXfyooi1wbXufUiOU76lN2z/view?usp=sharing

## Table relationships

| Relationship | Type | Foreign key |
|---|---|---|
| A user organizes events | 1:N | `events.organizer_id` → `users.id` |
| A user makes bookings | 1:N | `bookings.attendee_id` → `users.id` |
| An event receives bookings | 1:N | `bookings.event_id` → `events.id` |

Users and events also have a many-to-many (M:N) attendance relationship, which
goes through `bookings`. It is separate from the organizer relationship.

## Business rules

- Cancelling a booking restores its seats and keeps the record.
- Cancelled bookings are excluded from ticket sales and revenue.
- `total_price` is stored at booking time, so later price changes do not affect it.
- Organizers cannot book their own events.

## Files

| File | Purpose |
|---|---|
| `schema.sql` | Tables, constraints and triggers |
| `seed.sql` | Sample data |
| `queries.sql` | The four reports |

## How to run

```bash
createdb eventhive
psql -v ON_ERROR_STOP=1 -d eventhive -f schema.sql
psql -v ON_ERROR_STOP=1 -d eventhive -f seed.sql
psql -d eventhive -f queries.sql
```
