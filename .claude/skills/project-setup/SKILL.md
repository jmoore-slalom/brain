---
name: project-setup
description: Start a new project in the brain with the standard layout. Use when the user says "new project", "start a project", "set up a project for", or describes a new body of work with an outcome.
---

# Project setup

1. Get the project name and desired outcome. If the outcome is missing, ask one short question; otherwise proceed.
2. Create `projects/<kebab-name>/README.md` from `templates/project.md`. Fill the outcome, key people, due date, and any first next actions the user gave.
3. Create subfolders only if needed: `projects/<name>/notes/` for working notes, `projects/<name>/files/` for small reference files. Do not add empty folders without `.gitkeep`.
4. Create stubs in `people/` for key people who do not yet have notes.
5. Add a line to today's daily note linking the new project.
6. Commit: `Start project: <name>`.
7. Reply with the path and the first next action.

When a project finishes: set `status: done`, add a closing log line and a short retrospective, then move the folder to `archive/projects/`.
