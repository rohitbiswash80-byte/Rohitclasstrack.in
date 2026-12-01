# ClassTrack V2 (Supabase-backed prototype)

## Included
- Supabase email/password authentication
- Dashboard, student list and add student
- Class list
- Daily attendance with unique student/date record
- Assessment score entry and records
- CSV export

## Setup
1. Create a Supabase project.
2. In SQL Editor, run `supabase/schema.sql`.
3. Create at least one class record in Table Editor (`classes`, `name` field).
4. Create a user via Supabase Authentication (authorized accounts only).
5. Copy `.env.example` to `.env` and fill the project URL and anon/publishable key.
6. Install Node.js LTS.
7. In project directory, run `npm install`, then `npm run dev`.

## Important security limitation
This is a starter prototype, not production-ready. The example RLS policies allow all authenticated users to access all records. They are suitable only for controlled testing with fictional data. Before real school use, implement institution-level isolation, role/teacher permissions, audit logging, backup, retention and privacy controls; then review policies. Never expose service-role keys in the frontend. This version does not include a teacher-role assignment system or parent/student portals.
