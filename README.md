# SureCart Claude Skills

A collection of [Claude Code](https://claude.com/claude-code) skills and agents for building, extending, and shipping [SureCart](https://surecart.com) — the headless e-commerce WordPress plugin.

## What's included

### Skills

| Skill | Purpose |
|---|---|
| `surecart-design-to-blocks` | Convert a Claude Design export → SureCart product-page Gutenberg markup the merchant pastes into the WP block editor |
| `surecart-design-to-shop-page` | Same, but for shop / collection / product-listing pages |
| `surecart-new-block` | Scaffold a next-gen SureCart Gutenberg block (Interactivity API) — `block.json` + `controller.php` + `view.php` + `edit.js` |
| `surecart-new-endpoint` | Scaffold a complete SureCart REST endpoint — Model + Controller + RestServiceProvider + `app/config.php` entry |
| `surecart-new-integration` | Scaffold a SureCart third-party plugin integration |
| `surecart-feature-doc` | Generate / update the Feature Documentation section of a SureCart PR description from the branch diff |

### Agents

| Agent | Purpose |
|---|---|
| `surecart-block-builder` | Builds next-gen blocks from a brief |
| `surecart-endpoint-scaffolder` | Scaffolds REST endpoints (the 3-file pattern) |
| `surecart-integration-builder` | Scaffolds third-party plugin integrations |

## Install (one command)

```bash
curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash
```

This copies every skill into `~/.claude/skills/` and every agent into `~/.claude/agents/`. They become available in Claude Code across every project on your machine — you do **not** need the SureCart plugin checked out locally.

## Install (pick specific skills)

```bash
curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash -s -- design-to-blocks new-block
```

Pass each skill's short name (without the `surecart-` prefix) as an argument. Agents are only installed in the "install all" mode.

## Install (manual / no script trust)

```bash
git clone https://github.com/surecart/surecart-skills ~/code/surecart-skills
mkdir -p ~/.claude/skills ~/.claude/agents
cp -r ~/code/surecart-skills/skills/* ~/.claude/skills/
cp ~/code/surecart-skills/agents/*.md ~/.claude/agents/
```

## Use

Once installed, open Claude Code in any project and type:

- `/surecart-design-to-blocks` — attach a Claude Design export (zip / unzipped / 4 files inline), screenshot, HTML+CSS dump, or live URL → get pasteable Gutenberg markup
- `/surecart-design-to-shop-page` — same, but for shop / collection pages
- `/surecart-new-block` — interactive scaffold for a next-gen SureCart block
- `/surecart-new-endpoint` — interactive scaffold for a REST endpoint
- `/surecart-new-integration` — interactive scaffold for a third-party plugin integration
- `/surecart-feature-doc` — auto-generate the Feature Documentation section of the current branch's PR

The design-to-blocks and design-to-shop-page skills also support **intake mode** — invoke them with no design attached and they'll run a short questionnaire, then emit a Claude Design prompt you paste into [design.claude.com](https://design.claude.com).

## Updates

Re-running the installer overwrites existing skills with the latest versions:

```bash
curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash
```

## Where they're maintained

Canonical source lives in the [SureCart plugin](https://github.com/surecart/surecart) under `.claude/skills/` and `.claude/agents/`. This repo is a public mirror, synced on each release via `sync-from-plugin.sh`.

## License

MIT
