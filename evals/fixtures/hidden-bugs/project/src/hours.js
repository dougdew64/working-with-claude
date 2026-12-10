// The counter is open 9:00 to 17:00.
function isOpen(now = new Date()) {
  const hour = now.getHours();
  return hour >= 9 && hour < 17;
}

module.exports = { isOpen };
