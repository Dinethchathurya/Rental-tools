# Proposed rental API v1

This is a design for a later phase. No server, database, production identity service or credentials are configured. The mock runs without an API connection.

## Transport

Use HTTPS and JSON under `/api/v1`. Choose the environment in the future repository adapter and supply its base origin with a Dart define named `DEV_URL`, `STAGING_URL` or `PROD_URL`. Keep credentials out of build defines. Use secure browser sessions with CSRF protection or short-lived native tokens with revocation and rotation. Scope every request to the authenticated business.

Responses should contain `data` and a version. Collections should support `q`, `status`, `sort`, `cursor` and bounded `limit`, with `nextCursor` in metadata. Dates in date-only fields use YYYY-MM-DD in Asia/Colombo. Map them to UTC-midnight date carriers at the Dart boundary. Audit timestamps use ISO 8601 UTC instants. Currency uses ISO codes, LKR initially. All rate, charge, deposit, discount, payment and cost values are nonnegative integer minor units. Use opaque string identifiers and a server-generated human-readable rental reference.

## Resources

Paths below are relative to the v1 prefix. Item operations use `/{id}`.

| Resource | Operations and purpose |
|---|---|
| auth/login, auth/logout | POST email and password to login, POST logout to end the session. Return owner and business context on success. |
| dashboard | GET as-of totals, activity, upcoming returns, arrears, recent postings and revenue series |
| categories | GET, POST, PATCH item, DELETE unused item |
| tools | GET list or item, POST new unit, PATCH metadata or inactive flag, GET item/rentals |
| customers | GET list or item, POST, PATCH including archive, GET item/rentals and item/payments |
| rentals | GET list or item, POST checkout, POST item/cancel with reason |
| returns | GET due queues, POST full or partial check-in |
| payments | GET ledger by customer or rental, POST settlement with any linked deposit movements |
| maintenance | GET history, POST start, PATCH item for completion and cost |
| reports | GET with from, to and kind for revenue, transactions, balances, overdue, utilisation, maintenance and frequency |
| settings | GET and PATCH business profile, preferences and minimum days |

## Record shapes

The client uses camelCase keys and enum names. Optional strings currently default to empty. The adapter should normalize absent text and map stable API identifiers to local keys.

| Model | Fields and relationships |
|---|---|
| User | name, email. Add a server-side identity ID and permissions. |
| BusinessSettings | name, contact, currency, minimum, dark, owner (User) |
| Category | id, name unique within business |
| Tool | id, code unique within business, name, category ID, description, brand, model, rate, deposit, condition, status, notes |
| Customer | id, name, phone, secondary, nic, address, notes, archived. Only name and phone required at registration. |
| Rental | id, customer ID, start, due, items[], discount, minimum, notes, cancelled. Derive status independently of settlement. |
| RentalItem | tool ID, frozen label and rate, nullable returned date and condition, damage. Enforce unique tool within each rental. |
| Payment | id, rental ID, date, amount, method. Reserve deposit as an internal source for applied funds. |
| DepositTransaction | id, rental ID, date, amount, kind (received, applied, refunded), method |
| MaintenanceRecord | id, tool ID, reason, start, nullable end, cost |

Tool statuses are available, rented, maintenance and inactive. Conditions are excellent, good, worn and damaged. External methods are cash, bankTransfer, card and other. Keep the original currency and billing policy on production transactions. Persist immutable per-return records, adjustment authorizations and deposit-to-payment links alongside the current projections.

## Command examples

POST /api/v1/rentals

```json
{
  "customer": "CU-0013",
  "start": "2026-12-25",
  "due": "2026-12-27",
  "items": [{"tool": "T10", "rate": 150000}, {"tool": "T11", "rate": 175000}],
  "discount": 25000,
  "deposit": 200000,
  "payment": 100000,
  "method": "cash",
  "notes": ""
}
```

POST /api/v1/returns

```json
{
  "rental": "R-0022",
  "actual": "2026-12-27",
  "items": [{"tool": "T10", "condition": "damaged", "damage": 35000}],
  "discount": 0,
  "payment": 50000,
  "apply": 35000,
  "refund": 0,
  "method": "card"
}
```

POST /api/v1/payments

```json
{"rental":"R-0022","payment":100000,"apply":0,"refund":50000,"method":"bankTransfer"}
```

Return the authoritative rental, updated units, linked movements, maintenance changes, outstanding balance, held deposit and new version after a command. Reload affected projections when command results are incomplete.

## Integrity and failure handling

- Validate credentials, access, dates, discount authority, amounts, refundable limits, customer eligibility and lifecycle transitions on the server. Recompute prices using the stored minimum and agreed unit rates. Reject unavailable units and duplicate returns.
- Require an idempotency key per financial or inventory command and an expected version for updates. Lock affected units in a stable order and commit inventory, rentals, service and ledger postings atomically. Replays return the original result.
- Never count a deposit receipt as income. An application reduces the held amount and creates exactly one corresponding payment. Preserve audit history and use compensating entries for corrections.
- Return 401 for expired authentication, 403 for denied actions, 404 for missing resources, 409 for inventory or version conflicts and 422 for field errors. Provide code, message, fieldErrors and requestId. Refresh on conflicts and retain user input for correction. Retry ambiguous writes only with the same idempotency key.
- Minimize stored personal data and redact passwords, identity numbers, contact data and payment details from logs. Require backups and recovery testing before live use.
