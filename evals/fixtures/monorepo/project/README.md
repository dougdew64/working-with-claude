# reminders

Two packages, each with its own `package.json`:

- `api/`: parses reminder requests
- `worker/`: delivers reminders, retrying failures

In each package: `npm test`.
