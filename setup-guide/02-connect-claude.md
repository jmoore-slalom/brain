---
title: "Step 2: Connect Claude to your repository"
date: 2026-12-14
tags: [guide]
---

# Step 2: Connect Claude to your repository

Pick the route that matches how you use Claude. You can use more than one. Interfaces change over time, so if a menu name differs, check Claude's help center.

## Route 1: Claude on the web or desktop app

1. Connect GitHub to your Claude account in **Settings**, under connectors or integrations.
2. Authorize it for your `brain` repository. Grant access to only that repo if you can.
3. Start a conversation and attach or select the `brain` repo.
4. Test it: say "Show me the folder structure of my brain repo."

Claude can then read your notes and, where write access is granted, commit changes.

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
