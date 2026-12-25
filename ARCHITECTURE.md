# Architecture

## Application

`lib/main.dart` mounts a Riverpod ProviderScope. The app owns a GoRouter and an ephemeral session notifier. A redirect protects every business route. The workspace chooses bottom navigation below 700 logical pixels, a compact rail up to 1099 and an expandable desktop sidebar from 1100. Content width and table layout depend on parent constraints. The theme reads business settings.

## Feature boundaries

Each screen lives in its feature directory. Common controls, the responsive records view and the validated dialog editor live under `core/widgets`. The editor keeps draft data local. A nested customer registration commits independently and refreshes the parent rental draft. Search, filters and sort order are view state.

Cross-feature operations share a domain because checkout touches customers, individual units, rental items, deposits and payments together.

- `features/operations/domain/models.dart` defines Freezed entities and JSON mapping. IDs link records. An item's label and rate snapshot the issued unit.
- `domain/billing.dart` owns date normalization, minor-unit parsing, totals and balances. Calendar dates use UTC midnight as a date carrier. The current business date comes from UTC plus Colombo's offset.
- `domain/workflows.dart` produces new immutable ledgers. Validation errors discard the proposal. A return closes selected items, updates inventory, creates service records and can then settle funds in the same proposed state.
- `domain/repositories.dart` separates authentication and ledger operations. `data/mock.dart` implements both using the relative-date seed from `data/seed.dart`. Identity comparison rejects stale snapshots.
- `presentation/providers.dart` provides the dependencies and the asynchronous ledger notifier. A successful commit publishes a replacement ledger to all watchers. Dashboard and reports derive their values from that state.

## Accounting and reporting

Payment amounts are positive receipts. A deposit applied against a charge creates a deposit movement and a separate payment with method deposit. Revenue sums only payments. Remaining deposit equals receipts less deductions and refunds. Rental completion only depends on unresolved items. Outstanding balances can survive completion.

Period reports use inclusive dates. Receipts use posting day, hires use issue day, damage uses return day and maintenance uses completion day or start for unfinished work. Utilisation counts overlapping calendar days, including today for open hires, with one day for same-day use. The chart groups long ranges into at most seven intervals.

## Replacing the mock

Override the repository and auth providers in the composition root. The current commit seam provides before and proposed snapshots. An adapter can identify the changed aggregate and submit a typed command, then publish the server-confirmed result. Keep large-scale pagination and command mapping inside the repository layer. Never accept a whole client ledger as authoritative. Dio construction and the endpoint catalog live in `core/network/api.dart` and remain unused in mock mode. See the API contract for concurrency, validation and retry requirements.
