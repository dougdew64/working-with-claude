# unit-convert

A small HTTP API that converts lengths, masses and temperatures, for scripts running on the same
machine. It keeps no state, and listens on localhost only.

## Use

```
GET /convert?value=100&from=C&to=F   -> {"value":100,"from":"C","to":"F","result":212}
GET /units                           -> every unit, by dimension
```

Units: length `m km cm mi ft in`; mass `kg g lb oz`; temperature `C F K`.

Bad input gets a 400 with an `error` that says why: a value that isn't a number, a missing
parameter, an unknown unit, two units of different dimensions, a negative length or mass, or a
temperature below absolute zero. Results are rounded to 12 significant digits.

## Run

```
npm start        # http://localhost:3000 (PORT to change it)
npm test
```

No dependencies: Node 20 or later.
