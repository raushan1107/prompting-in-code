# Project Atlas: invoice database migration plan (fictional)

Owner: Fatima Khan (SRE). Reviewer: Meera Iyer.
Goal: move the invoice-service database from self-managed PostgreSQL 12 on a VM
to a managed PostgreSQL 16 service before PostgreSQL 12 support ends for us on 31 March.

## Plan
1. Create the managed instance and copy the schema (week of 2 March).
2. Replicate data with logical replication from 9 March.
3. Cutover on Saturday 14 March, 01:00 to 03:00 UTC (two-hour window).
4. Point invoice-service and the export worker at the new host by changing DATABASE_URL.
5. Rollback: restore the nightly backup to the old VM if anything goes wrong.

## Notes
- Last full restore test (Nov) took about 4 hours.
- We use the pgcrypto and pg_cron extensions. pg_cron support on the managed tier "to be checked".
- No load test planned; traffic at 01:00 UTC is low anyway.
- Fatima is the only person who has run a cutover before. She is on leave 13 to 17 March.
- The reporting team reads the old database directly. They have not been told yet.
- Logical replication does not copy sequences; "we will fix them on the night".
