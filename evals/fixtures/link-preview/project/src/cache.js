// Simple in-memory cache for previews.
// TODO: entries never expire. Pages change, so previews should go stale after a while.
// TODO: the cache grows forever. Add a size limit (LRU?).

const entries = new Map();

function get(key) {
  return entries.get(key);
}

function set(key, value) {
  entries.set(key, value);
}

function size() {
  return entries.size;
}

function clear() {
  entries.clear();
}

module.exports = { get, set, size, clear };
