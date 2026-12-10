const app = require("./app");
const store = require("./store");

// clean up expired tasks every minute
setInterval(() => {
  store.removeExpired();
}, 60 * 1000);

app.listen(3000, () => {
  console.log("team-tasks listening on 3000");
});
