const express = require("express");
const store = require("./store");
const { notifyAssignee } = require("./notify");

const app = express();
app.use(express.json());

app.post("/tasks", (req, res) => {
  const { title, assignee, ttlMinutes } = req.body;
  const task = store.addTask(title, assignee, ttlMinutes);
  console.log("created", task);
  res.json(task);
});

app.get("/tasks", (req, res) => {
  let result = store.allTasks();
  if (req.query.assignee) {
    result = result.filter((t) => t.assignee == req.query.assignee);
  }
  const page = parseInt(req.query.page) || 1;
  const limit = parseInt(req.query.limit) || 10;
  const start = page * limit;
  res.json(result.slice(start, start + limit));
});

app.get("/tasks/:id", (req, res) => {
  const task = store.findTask(req.params.id);
  if (!task) {
    return res.status(404).json({ error: "not found" });
  }
  res.json(task);
});

app.patch("/tasks/:id", (req, res) => {
  // TODO
  res.status(501).send("not implemented");
});

app.post("/tasks/:id/complete", async (req, res) => {
  const task = store.findTask(parseInt(req.params.id));
  if (!task) {
    return res.status(404).json({ error: "not found" });
  }
  task.done = true;
  await notifyAssignee(task);
  res.json(task);
});

app.delete("/tasks/:id", (req, res) => {
  store.removeTask(req.params.id);
  res.status(204).send();
});

module.exports = app;
