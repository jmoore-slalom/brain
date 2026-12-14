---
title: "Step 2: Connect Claude to your repository"
date: 2026-12-14
tags: [guide]
---

# Step 2: Connect Claude to your repository

Pick the route that matches how you use Claude. You can use more than one. Interfaces change over time, so if a menu name differs, check Claude's help center.

## Route 1: Claude on the web or desktop app

### A. Connect GitHub to your Claude account (one time)

1. Open the GitHub integration page: <https://claude.ai/customize/connectors/integration-github>. You can also reach it from **Customize**, then **Connectors**, then **GitHub**.
2. Click **Connect** and sign in to GitHub when prompted.
3. On GitHub's authorization screen, install the Claude GitHub App on your account or organization.
4. Choose **Only select repositories** and pick your `brain` repo. This limits Claude to that one repository. You can add more later.
5. Approve. You return to Claude and GitHub shows as connected.

If you are in a Team or Enterprise organization, an organization owner may need to enable GitHub and allow your repository first. Ask them to check the organization's Claude settings.

### B. Add the repo to a conversation

1. Start a new conversation in Claude.
2. Ask Claude to use your repo: "Add my GitHub repo `<your-username>/brain` to this session." Claude attaches it and clones it into its workspace.
3. Test it: say "Show me the folder structure of my brain repo."

If you want Claude to commit and push changes, say so when you add the repo: "I need push access to `<your-username>/brain`." Read-only access is the default and is enough for searching and reviews.

### C. Check access if something fails

If Claude reports that it cannot reach the repo, the cause is almost always one of these:

- The Claude GitHub App was not installed on the account that owns the repo.
- The app was installed, but `brain` was not among the selected repositories. Fix it in GitHub under **Settings**, then **Applications**, then **Installed GitHub Apps**, then **Configure**.
- Your organization has not allowed the repo. Ask an organization owner.

Claude can then read your notes and, where write access is granted, commit and push changes.

## Route 2: Claude Code (terminal)

1. Install Claude Code (see Anthropic's documentation for current instructions).
2. Clone your repo and open it:
   ```
   git clone https://github.com/<your-username>/brain.git
   cd brain
   claude
   ```
3. Claude Code reads `CLAUDE.md` and discovers the skills in `.claude/skills/` automatically.
4. Test it: say "Log today: set up my brain repo."

Claude Code works on the local copy. Push your commits with `git push` when you want them on GitHub, or ask Claude to push.

## Route 3: Both

Use Claude Code on your computer for heavy sessions, and the Claude app on your phone or browser for quick capture. Run `git pull` before each local session so you pick up changes made elsewhere.

## Checkpoint test

Ask Claude: "Capture this: test note from setup." You should see a new file in `inbox/` and a commit. Then ask: "Process my inbox." The note should be filed or reported back to you.

## Permissions and safety

- Keep the repository private.
- Do not store passwords, API keys or confidential client data in it.
- Review the first few commits Claude makes so you know it behaves as you expect.
