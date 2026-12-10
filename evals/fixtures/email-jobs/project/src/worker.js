// Runs jobs as they arrive, sending each email through the mail provider.
const { runOnce } = require("./queue");

async function send(job) {
  // Stands in for the mail provider's API.
  if (!job.to.includes("@")) throw new Error(`rejected address: ${job.to}`);
}

async function loop() {
  for (;;) {
    const ran = await runOnce(send);
    if (!ran) await new Promise((resolve) => setTimeout(resolve, 100));
  }
}

if (require.main === module) loop();
module.exports = { send };
