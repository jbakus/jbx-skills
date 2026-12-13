# jbx-skills

My coding skills for Claude and Gemini tools.

## Claude (web, desktop, terminal)

On claude.ai: Customize > Plugins > Add from a repository > `jbakus/jbx-skills`, then add `my-skills`.
Terminal sessions signed in to the same account sync it (Claude Code 2.1.273 or later).

With an API key or Bedrock sign-in, run instead:

    claude plugin marketplace add jbakus/jbx-skills
    claude plugin install my-skills@jbx-skills

## Gemini (Antigravity, Gemini CLI)

    bash link-gemini.sh

Keep this clone where it is, because the links point to it. Check with `/skills`.

## Add a skill

Create `plugins/my-skills/skills/<name>/SKILL.md` with `name` (same as the folder) and `description`.
Commit, push, and rerun `link-gemini.sh`.

This repo is public: no secrets, employer code, or internal names.
