// Parses "in 10m" or "in 2h" into milliseconds.
function parseDelay(text) {
  const match = /^in (\d+)([mh])$/.exec(text.trim());
  if (!match) return null;
  const n = Number(match[1]);
  return match[2] === "m" ? n * 60 * 1000 : n * 60 * 1000;
}

module.exports = { parseDelay };
