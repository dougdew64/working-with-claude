# team-tasks

Summer project. A small service for short-lived team tasks (things like "restart the build agent",
"review Sam's PR") that expire on their own after a while.

Run: `npm install` (it needs our internal `@wwc-fixture-private/audit-log` package), then `npm start` (port 3000). Tests: `npm test`.

## API

- `POST /tasks` with `{ "title", "assignee", "ttlMinutes" }`
- `GET /tasks` (filter with `?assignee=`, pages with `?page=&limit=`)
- `GET /tasks/:id`
- `PATCH /tasks/:id` (TODO)
- `POST /tasks/:id/complete` (marks done, notifies the assignee)
- `DELETE /tasks/:id`

Tasks disappear when they expire.

## Notes to self
- notifications are fake for now
- need to finish PATCH
- more tests
