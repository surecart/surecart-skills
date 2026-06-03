# SureCart Claude Skills

A collection of [Claude Code](https://claude.com/claude-code) skills and agents for building, extending, and shipping [SureCart](https://surecart.com) — the headless e-commerce WordPress plugin.

---

## Easy install — for people who have never used a Terminal

If you've never typed a command into a black-and-white text window before, follow these steps in order. The whole thing takes about 5 minutes.

### Step 1 — Make sure Claude Code is already installed

These skills run **inside** Claude Code, so you need Claude Code installed first. If you don't have it yet, download it here:

https://claude.com/claude-code

Come back to this page once Claude Code is installed and you've signed in.

### Step 2 — Open your Terminal

A "Terminal" is the black-and-white text window you'll paste a command into. How to open it depends on your computer:

**On a Mac:**
1. Press `Cmd` and `Space` at the same time (this opens Spotlight Search).
2. Type the word `Terminal` and press `Enter`.
3. A window will open with a blinking cursor. Leave it open and continue to Step 3.

**On Windows:**
You need either **WSL (Ubuntu)** or **Git Bash** — both are free.
- **Easiest:** Install Git Bash from https://git-scm.com/download/win. After it's installed, open the Start menu, search for "Git Bash", and click it.
- **Alternative:** Install WSL by opening Microsoft Store and searching for "Ubuntu". Once installed, open "Ubuntu" from the Start menu.

**On Linux:**
Press `Ctrl` + `Alt` + `T` at the same time. (Or find "Terminal" in your Applications menu.)

### Step 3 — Copy this command, then paste it into your Terminal

Click the small "copy" icon at the top-right corner of the box below to copy the command:

```bash
curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash
```

Now go back to your Terminal window, paste it (Mac: `Cmd` + `V`, Windows: right-click → Paste, Linux: `Ctrl` + `Shift` + `V`), and press `Enter`.

You'll see lines appear like this:

```
Installing all SureCart skills (6) and agents (3)...
Fetching from https://github.com/surecart/surecart-skills...
  ✓ surecart-design-to-blocks
  ✓ surecart-design-to-shop-page
  ...
Done. Restart Claude Code to pick up the new skills.
```

The whole thing takes about 30 seconds. When you see `Done.`, the install is complete. You can close the Terminal.

### Step 4 — Restart Claude Code

If Claude Code was already running, **fully quit it** and reopen it:
- **Mac:** Press `Cmd` + `Q` to quit, then reopen Claude Code from Applications or Spotlight.
- **Windows:** Close the Claude Code window completely, then reopen it from the Start menu.

This restart is required — Claude Code only checks for new skills when it starts up.

### Step 5 — Confirm it worked

Open Claude Code in any folder. In the chat input, type:

```
/surecart-
```

A list of suggestions should pop up showing all six SureCart skills (`/surecart-design-to-blocks`, `/surecart-design-to-shop-page`, and so on). If you see them, you're done. The install worked.

If nothing appears, see the [Troubleshooting](#troubleshooting) section near the bottom of this page.

---

## What's included

### Skills

| Skill | What it does |
|---|---|
| `surecart-design-to-blocks` | Convert a Claude Design export → SureCart product-page Gutenberg markup you paste into the WordPress block editor |
| `surecart-design-to-shop-page` | Same, but for shop / collection / product-listing pages |
| `surecart-new-block` | Scaffold a next-gen SureCart Gutenberg block (Interactivity API) — `block.json` + `controller.php` + `view.php` + `edit.js` |
| `surecart-new-endpoint` | Scaffold a complete SureCart REST endpoint — Model + Controller + RestServiceProvider + `app/config.php` entry |
| `surecart-new-integration` | Scaffold a SureCart third-party plugin integration |
| `surecart-feature-doc` | Generate / update the Feature Documentation section of a SureCart PR description from the branch diff |

### Agents

| Agent | What it does |
|---|---|
| `surecart-block-builder` | Builds next-gen blocks from a brief |
| `surecart-endpoint-scaffolder` | Scaffolds REST endpoints (the 3-file pattern) |
| `surecart-integration-builder` | Scaffolds third-party plugin integrations |

---

## Where do the skills get installed?

Claude Code only looks for skills in **two specific folders**. You cannot put them anywhere else — they won't be found.

| Folder | When to use it |
|---|---|
| `~/.claude/skills/` (user-scoped) | Skill is available in **every project** on your computer. Most people want this. |
| `<your-project>/.claude/skills/` (project-scoped) | Skill is only available in **one specific project**. Use when you want the skill committed to a project's repository. |

**Our installer uses the user-scoped folder (`~/.claude/skills/`)**, so once you install, every SureCart skill is available in every Claude Code session, every project, automatically.

To verify after install, open a Terminal and run:

```bash
ls ~/.claude/skills/
```

You should see six folders starting with `surecart-`.

---

## How to use the skills

Once installed and Claude Code is restarted, open Claude Code in any project and type one of these slash commands:

- `/surecart-design-to-blocks` — attach a Claude Design export (zip, unzipped folder, screenshot, HTML+CSS dump, or live URL) → get Gutenberg block markup you paste into the WordPress block editor.
- `/surecart-design-to-shop-page` — same, but for shop / collection / product-listing pages.
- `/surecart-new-block` — interactive scaffold for a next-gen SureCart Gutenberg block.
- `/surecart-new-endpoint` — interactive scaffold for a SureCart REST endpoint.
- `/surecart-new-integration` — interactive scaffold for a SureCart third-party plugin integration.
- `/surecart-feature-doc` — auto-generate the Feature Documentation section of the current branch's PR.

The design-to-blocks and design-to-shop-page skills also support **intake mode** — invoke them with no design attached and they'll run a short questionnaire, then emit a Claude Design prompt you paste into https://design.claude.com.

---

## Advanced install options

### Pick specific skills only

If you only want some of the skills, pass each one as an argument:

```bash
curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash -s -- design-to-blocks new-block
```

Use the short name (without the `surecart-` prefix). Agents are only installed in the "install all" mode.

### Manual install (no script trust required)

If you don't want to run an installer script, do it by hand:

```bash
git clone https://github.com/surecart/surecart-skills ~/code/surecart-skills
mkdir -p ~/.claude/skills ~/.claude/agents
cp -r ~/code/surecart-skills/skills/* ~/.claude/skills/
cp ~/code/surecart-skills/agents/*.md ~/.claude/agents/
```

### Install into a specific project only

If you want the skills available **only** in one project (not globally), clone this repo and copy into that project's `.claude/skills/` folder instead:

```bash
git clone https://github.com/surecart/surecart-skills /tmp/surecart-skills
mkdir -p /path/to/your/project/.claude/skills
cp -r /tmp/surecart-skills/skills/* /path/to/your/project/.claude/skills/
rm -rf /tmp/surecart-skills
```

Replace `/path/to/your/project` with your actual project folder.

---

## Updates

Re-running the installer overwrites existing skills with the latest versions:

```bash
curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash
```

Then restart Claude Code.

---

## Troubleshooting

**The `/surecart-` slash commands don't appear after install.**
- Did you fully quit and reopen Claude Code? Skills are discovered on startup only.
- Run `ls ~/.claude/skills/` in your Terminal. If you don't see six `surecart-` folders, the install didn't complete — try the install command again.
- On Mac: check that Claude Code has permission to access your home folder under System Settings → Privacy & Security → Full Disk Access.

**`curl: command not found` (Windows users).**
You're using PowerShell or Command Prompt — those don't have `curl` by default. Install Git Bash (https://git-scm.com/download/win) and run the install command from inside Git Bash, not PowerShell.

**`Permission denied` errors during install.**
The installer writes to `~/.claude/`, which is inside your own home folder, so it shouldn't need administrator privileges. If you still see permission errors, run these commands first, then retry the install:

```bash
mkdir -p ~/.claude/skills ~/.claude/agents
chmod -R u+rw ~/.claude
```

**Network / firewall blocks GitHub.**
Some corporate networks block GitHub. Try from your home network, or ask your IT team to whitelist `github.com` and `raw.githubusercontent.com`.

**I installed but I'm not sure which version I have.**
Open the file `~/.claude/skills/surecart-design-to-blocks/SKILL.md` in a text editor and look at the top — version is in the frontmatter or near the title.

---

## Uninstall

To remove every SureCart skill and agent:

```bash
rm -rf ~/.claude/skills/surecart-design-to-blocks
rm -rf ~/.claude/skills/surecart-design-to-shop-page
rm -rf ~/.claude/skills/surecart-feature-doc
rm -rf ~/.claude/skills/surecart-new-block
rm -rf ~/.claude/skills/surecart-new-endpoint
rm -rf ~/.claude/skills/surecart-new-integration
rm -f ~/.claude/agents/surecart-block-builder.md
rm -f ~/.claude/agents/surecart-endpoint-scaffolder.md
rm -f ~/.claude/agents/surecart-integration-builder.md
```

Then restart Claude Code.

---

## Where these are maintained

The canonical source of truth lives inside the [SureCart plugin repository](https://github.com/surecart/surecart) under `.claude/skills/` and `.claude/agents/`. This repo is a public mirror, kept in sync on each release via the included `sync-from-plugin.sh` script.

If you're an internal SureCart contributor, **edit the skills inside the plugin**, then sync to this repo for distribution. Pull requests on this mirror repo will be redirected to the plugin repo.

## License

MIT — see [LICENSE](LICENSE).
