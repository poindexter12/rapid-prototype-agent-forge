# FORGE Kit

FORGE is a rapid-prototyping helper for Claude or Claude Code.

It provides:

- A high-compliance agent (`@forge`) that builds runnable prototypes fast
- A standard config file (`forge.config.yaml`) describing stack + features
- Scripts to install the kit into any repo as a submodule
- Automatic bootstrapping of the Claude agent + config

## Install into another repo

From the root of an existing Git repo:

```bash
bash <(curl -s https://raw.githubusercontent.com/poindexter12/rapid-prototype-agent-forge/main/scripts/forge_install.sh)
```

## After installing

1. Edit `forge.config.yaml` in the root of your project
2. Open your project in Claude
3. Invoke the agent using:

```
@forge
Load forge.config.yaml and ask preflight questions. Then begin the initial prototype.
```

FORGE will read your config, ask a few targeted questions, then create a complete runnable vertical slice using your stack (Next.js, FastAPI, SQLite/SQLModel, etc.).
