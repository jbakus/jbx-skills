# my-skills

My coding skills for Claude and Gemini tools.

## Claude (web, desktop, terminal)

On claude.ai: Customize > Plugins > Add from a repository > `jbakus/jbx-skills`, then add `my-skills`.
Terminal sessions signed in to the same account sync it (Claude Code 2.1.273 or later).

With an API key or Bedrock sign-in, run instead:

    claude plugin marketplace add jbakus/jbx-skills
    claude plugin install my-skills@my-skills

Skills show up as `/my-skills:<name>`. Check with `/skills`.

## Gemini (Antigravity, Gemini CLI)

Clone the repo and link the skills. This covers the Antigravity App, IDE and CLI, and Gemini CLI:

    git clone https://github.com/jbakus/jbx-skills.git ~/Projects/code/jbx-skills
    bash ~/Projects/code/jbx-skills/link-gemini.sh

It links each skill into `~/.gemini/config/skills` (Antigravity) and `~/.agents/skills` (Gemini CLI).
Keep the clone where it is, because the links point to it. To update, `git pull` and rerun the script.
Check with `/skills` (in a running Antigravity CLI session, `/skills reload` first).

Antigravity CLI only, without a clone, install it as a plugin instead (don't do both, or each skill loads twice):

    agy plugin install https://github.com/jbakus/jbx-skills

Gemini CLI extensions (`gemini extensions install`) are not supported:
they only read `skills/<name>/`, and these skills sit in category folders.

## Matt Pocock's skills

Several of these, such as `to-spec` and `wayfinder`, need an issue tracker.
In each repo where you use them, run `setup-matt-pocock-skills` once first.

## Add a skill

Create `skills/my-skills/<source>/<category>/<name>/SKILL.md` with `name` (same as the folder) and `description`.
Skill names must be unique across all folders.

If the skill is in a category folder that is new, add that folder to `skills` in both
`.claude-plugin/plugin.json` and `.antigravity-plugin/plugin.json`: they only look one level deep.
`link-gemini.sh` finds skills at any depth on its own.

Commit, push, and rerun `link-gemini.sh`.

This repo is public: no secrets, employer code, or internal names.

## Copying a skill from someone else

Check that its license allows it (MIT does). Put its `LICENSE` file in the skill's folder,
and note the source and any changes in `NOTICE.md`.
