
"use strict";

const STORAGE_KEY = "raviduStudyPlanner.tasks.v1";
const form = document.querySelector("#taskForm");
const titleInput = document.querySelector("#taskTitle");
const dateInput = document.querySelector("#taskDate");
const list = document.querySelector("#taskList");
const count = document.querySelector("#taskCount");
const empty = document.querySelector("#emptyState");
const filters = [...document.querySelectorAll(".filter")];
let currentFilter = "all";

function loadTasks() {
  try {
    const value = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
    return Array.isArray(value) ? value.filter((task) => task && typeof task.title === "string") : [];
  } catch {
    return [];
  }
}

let tasks = loadTasks();

function saveTasks() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(tasks));
}

function renderTasks() {
  list.replaceChildren();
  const visible = tasks.filter((task) => {
    if (currentFilter === "active") return !task.completed;
    if (currentFilter === "completed") return task.completed;
    return true;
  });
  count.textContent = String(tasks.filter((task) => !task.completed).length);
  empty.hidden = visible.length > 0;

  for (const task of visible) {
    const item = document.createElement("li");
    item.className = `task-item${task.completed ? " completed" : ""}`;

    const checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.checked = Boolean(task.completed);
    checkbox.setAttribute("aria-label", `Mark ${task.title} ${task.completed ? "to do" : "done"}`);
    checkbox.addEventListener("change", () => {
      task.completed = checkbox.checked;
      saveTasks();
      renderTasks();
    });

    const copy = document.createElement("div");
    copy.className = "task-copy";
    const taskTitle = document.createElement("span");
    taskTitle.className = "task-title";
    taskTitle.textContent = task.title;
    copy.append(taskTitle);
    if (task.dueDate) {
      const due = document.createElement("span");
      due.className = "task-date";
      due.textContent = `Due ${task.dueDate}`;
      copy.append(due);
    }

    const remove = document.createElement("button");
    remove.className = "delete";
    remove.type = "button";
    remove.textContent = "Delete";
    remove.setAttribute("aria-label", `Delete ${task.title}`);
    remove.addEventListener("click", () => {
      tasks = tasks.filter((entry) => entry.id !== task.id);
      saveTasks();
      renderTasks();
    });

    item.append(checkbox, copy, remove);
    list.append(item);
  }
}

form.addEventListener("submit", (event) => {
  event.preventDefault();
  const title = titleInput.value.trim();
  if (!title) return;
  tasks.unshift({ id: crypto.randomUUID(), title, dueDate: dateInput.value, completed: false });
  saveTasks();
  form.reset();
  renderTasks();
  titleInput.focus();
});

filters.forEach((button) => button.addEventListener("click", () => {
  currentFilter = button.dataset.filter;
  filters.forEach((filter) => filter.classList.toggle("active", filter === button));
  renderTasks();
}));

document.querySelector("#clearCompleted").addEventListener("click", () => {
  tasks = tasks.filter((task) => !task.completed);
  saveTasks();
  renderTasks();
});

renderTasks();
