# email-jobs

The shop's web pages hand emails (receipts, password resets) to this queue instead of sending
them while the customer waits. A worker sends them through the mail provider's API, which is
sometimes down for a few minutes, and now and then rejects an address outright.

Run the worker: `npm start`. Tests: `npm test`.
