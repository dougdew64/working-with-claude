// The delay before each retry: doubling from one second, capped at a minute.
function backoff(attempt) {
  return Math.min(1000 * 2 ** attempt, 60000);
}

module.exports = { backoff };
