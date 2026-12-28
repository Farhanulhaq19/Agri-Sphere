// One-at-a-time lock per key (e.g. per machine), so two booking requests that
// arrive at the same moment cannot both pass the "is this slot free?" check.
// NFR-02 / TC-N2-02: 10 users booking the same slot -> exactly one succeeds.
// Works for one server process (how AgriSphere is deployed).
const tails = new Map();

async function withLock(key, fn) {
  const prev = tails.get(key) || Promise.resolve();
  let release;
  const mine = new Promise(r => { release = r; });
  const tail = prev.then(() => mine);
  tails.set(key, tail);
  await prev;
  try {
    return await fn();
  } finally {
    release();
    if (tails.get(key) === tail) tails.delete(key);
  }
}

module.exports = { withLock };
