# Tech debt

**Purpose:** bugs and other problems found and not yet fixed, each with a disposition, and when to
look for more.
**Status:** the order and the triggers bind; the list is a record.
**Read when:** before starting a Ranked item, and whenever the developer caught a defect.

**Order:** first, anything that shows something false or loses data; it doesn't wait for its
turn. Then anything that makes Claude guess instead of check. Then the rest.

**Look for more:** before starting a Ranked item, in the code it will touch; whenever the
developer, not a test, caught a defect (ask "who caught it?": the missing check is the debt);
and after a burst of heavy change, over what changed.

## Deferred
<!-- One line each, numbered D1, D2, ... (kept forever): the problem, where it is, [confirmed]
     (seen by running it) or [read] (from the code only), then its disposition: "fix before #4",
     "fix first", or "accepted: why". -->
