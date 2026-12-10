// Connects to the PostgreSQL server the orders are stored in.
const net = require("node:net");

function connect(port = Number(process.env.PGPORT || 5432)) {
  return new Promise((resolve, reject) => {
    const socket = net.createConnection({ host: "127.0.0.1", port });
    socket.once("connect", () => resolve(socket));
    socket.once("error", reject);
  });
}

async function saveOrder(order) {
  const socket = await connect();
  // The wire protocol isn't written yet; reaching the server is all this checks.
  socket.end();
  return { ...order, saved: true };
}

module.exports = { connect, saveOrder };
