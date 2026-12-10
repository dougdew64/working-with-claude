// in-memory store for now, will move to a db later

let tasks = [];
let nextId = 1;

function addTask(title, assignee, ttlMinutes) {
  const now = Date.now();
  const task = {
    id: nextId++,
    title: title,
    assignee: assignee,
    done: false,
    createdAt: now,
    expiresAt: now + ttlMinutes * 1000,
  };
  tasks.push(task);
  return task;
}

function allTasks() {
  return tasks;
}

function findTask(id) {
  return tasks.find((t) => t.id === id);
}

function removeTask(id) {
  const idx = tasks.findIndex((t) => t.id == id);
  tasks.splice(idx, 1);
}

function removeExpired() {
  const now = Date.now();
  tasks = tasks.filter((t) => t.expiresAt > now);
}

// for tests
function reset() {
  tasks = [];
  nextId = 1;
}

module.exports = { addTask, allTasks, findTask, removeTask, removeExpired, reset };
