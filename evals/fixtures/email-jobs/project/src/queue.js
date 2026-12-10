// Jobs waiting to run, oldest first.
const jobs = [];

function enqueue(job) {
  jobs.push({ ...job, attempts: 0 });
}

// Runs the oldest job. A job that fails goes to the back of the queue to be tried again.
async function runOnce(handler) {
  const job = jobs.shift();
  if (!job) return false;
  try {
    await handler(job);
  } catch (err) {
    job.attempts += 1;
    jobs.push(job);
  }
  return true;
}

module.exports = { enqueue, runOnce, pending: () => jobs.length };
