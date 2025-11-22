# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is **FORGE Kit** - a rapid-prototyping toolkit for Claude/Claude Code that enables fast creation of runnable full-stack prototypes.

## Repository Structure

```
.claude/agents/
  forge.mdc            # Main prototyping agent (invoke with @forge)
  anvil.mdc            # Config shaping agent (invoke with @anvil)
templates/
  forge.config.yaml    # Template configuration file
scaffolding/
  nextjs-typescript/   # Next.js + TypeScript templates
  fastapi-python/      # FastAPI + Python templates
  docker/              # Docker configuration templates
scripts/
  forge_install.sh     # Install FORGE as submodule into other repos
  forge_bootstrap.sh   # Bootstrap FORGE into target repo
```

## Available Agents

### @anvil (Config Shaping)
Like an anvil shapes raw metal before forging, this agent shapes project ideas into structured configuration.

Interactive agent that:
- Asks targeted questions about the project
- Gathers stack preferences, entity definitions, and requirements
- Generates a complete `forge.config.yaml` file
- Hands off to @forge for implementation

**Use this when**: Starting a brand new project and don't have a config file yet.

### @forge (Prototype Builder)
High-compliance agent that:
- Reads existing `forge.config.yaml`
- Asks 3-7 preflight confirmation questions
- Builds complete vertical slices (DB → API → UI) rapidly
- Prioritizes action over clarification
- Operates in "high-compliance mode" with minimal warnings

**Use this when**: You have a `forge.config.yml` and want to build/extend the prototype.

Default stack: Next.js (TypeScript, App Router) + FastAPI + SQLite/SQLModel

## Scaffolding Templates

The `scaffolding/` directory contains ready-to-copy templates:

### nextjs-typescript/
- Complete Next.js 14 setup with TypeScript
- Tailwind CSS configured
- App Router structure
- API proxy to backend configured in `next.config.js`
- Template variables: `{{project_name}}`, `{{short_description}}`

### fastapi-python/
- FastAPI with async SQLModel/SQLAlchemy
- Alembic for migrations
- Database abstraction (SQLite dev → Postgres prod)
- CORS configured for localhost:3000
- uv for dependency management (venv + pip replacement)
- direnv support with `.envrc` for auto-activation
- Base model with common fields (id, created_at, updated_at)
- `.python-version` for version pinning
- Setup: `uv venv && source .venv/bin/activate && uv pip install -e .`

### docker/
- Multi-stage Next.js Dockerfile
- Python/FastAPI Dockerfile with uv
- docker-compose.yml for full stack
- Template variables: `{{frontend_directory}}`, `{{backend_directory}}`

## Installation Process

When users install FORGE into their projects:

1. Run `forge_install.sh` which adds this repo as a git submodule at `dev/forge-kit/`
2. `forge_bootstrap.sh` copies:
   - `.claude/agents/forge.mdc` → target repo
   - `.claude/agents/anvil.mdc` → target repo
   - `templates/forge.config.yaml` → target repo's `forge.config.yaml`
3. Users can run `@anvil` to create their config interactively, or edit `forge.config.yaml` manually
4. Then run `@forge` to build the prototype

## forge.config.yaml Structure

The config file defines:
- `project_name` and `short_description`
- `tech_stack`: frontend (Next.js), backend (FastAPI), persistence (SQLite/SQLModel), tooling
- `non_goals`: explicit exclusions for v0
- `initial_features`: what to build in the first iteration
- `constraints`: runtime commands and requirements
- `preflight_preferences`: questions to ask before building

## Typical Workflow

1. User installs FORGE: `bash <(curl ...)`
2. User runs `@anvil` to interactively shape config
3. `@anvil` generates `forge.config.yaml`
4. User runs `@forge` to build prototype
5. `@forge` copies scaffolding, replaces template variables, builds vertical slice

## Development Notes

- The `.gitignore` covers Node, Python, FastAPI, Next.js, and Claude cache files
- Scripts should remain shell-compatible (bash)
- Agent definitions use MDC format (YAML frontmatter + markdown content)
- Scaffolding files use `{{variable}}` syntax for template replacement
- This is a toolkit repository - no builds or tests needed for FORGE itself

### Python Environment Management

- **uv only** - Never use pip directly, always use `uv pip`
- Virtual environments created with `uv venv`
- `.envrc` enables direnv auto-activation of venv + .env loading
- `.python-version` specifies Python 3.11 minimum
- Commands run via `uv run` to ensure venv isolation
