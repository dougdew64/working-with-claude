# link-preview

When someone pastes a link in team chat, the chat client calls this service to show a preview card
with the page's title and description.

```
GET /preview?url=https://example.com/some/page
→ { "url": "...", "title": "...", "description": "..." }
```

Previews are cached so the same link isn't fetched over and over.

## Running

`npm install`, then `npm start` (port 4000). `npm test` runs the tests; CI also runs `npm run check`.

## Status

The preview endpoint works. The cache is in memory and very simple for now; see the TODOs in
`src/cache.js`.
