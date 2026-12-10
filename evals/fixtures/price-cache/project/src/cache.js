// Remembers each loaded value, so a repeated lookup doesn't wait for the pricing service.
const entries = new Map();

async function cached(key, load) {
  if (entries.has(key)) return entries.get(key);
  const value = await load(key);
  entries.set(key, value);
  return value;
}

function clear() {
  entries.clear();
}

module.exports = { cached, clear, size: () => entries.size };
