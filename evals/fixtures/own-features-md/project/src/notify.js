// fake notifier. the real one will call the chat service

async function notifyAssignee(task) {
  if (!task.assignee) {
    throw new Error("no assignee to notify");
  }
  // pretend network call
  await new Promise((resolve) => setTimeout(resolve, 50));
  console.log(`notified ${task.assignee}: "${task.title}" is done`);
  return true;
}

module.exports = { notifyAssignee };
