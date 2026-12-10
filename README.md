\# Store Rating Relational Database Schema \& Queries



Relational SQL schema and reporting queries for a multi-role store rating platform (`ADMIN`, `USER`, `STORE\_OWNER`).



\## Key Components

\- \*\*Normalized Tables:\*\* `users`, `stores`, and `ratings` with primary/foreign keys and cascading deletes.

\- \*\*Data Integrity:\*\* `CHECK` constraints for valid roles and 1-to-5 rating bounds, plus a unique constraint on `(user\_id, store\_id)`.

\- \*\*Indexing \& Queries:\*\* B-tree indexes on `store\_name` and `store\_id`, aggregate rating calculations (`AVG`, `COUNT`, `COALESCE`), atomic upserts, and dashboard queries.

