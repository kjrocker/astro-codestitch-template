# Docker Setup for Claude Code

This document describes the Docker setup for running Claude Code in a containerized, permissive environment for working on the Former Fusion project.

## Overview

The Docker container provides:
- **Isolated environment** for running Claude Code with dangerous mode enabled
- **Node.js 22 (LTS)** with PNPM package manager
- **Claude Code CLI** pre-installed and ready to use
- **Full project access** with persistent configuration

**Purpose**: This setup is specifically for running Claude Code more dangerously in an isolated container, not for building or running the Astro application (use native `pnpm` commands for that).

## Prerequisites

- Docker and Docker Compose installed
- Anthropic API key (for Claude Code)

## Quick Start

```bash
# Set required environment variables
export ANTHROPIC_API_KEY=your_api_key_here
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)

# Start bash shell in container, then run claude
docker compose run --rm claude
# Inside: claude

# Or run Claude directly
docker compose run --rm claude claude
```

**Note**: The `USER_ID` and `GROUP_ID` variables ensure files created in the container have the correct ownership on your host system.

Once inside the container, you can run any command with dangerous mode enabled:
- `claude` - Start Claude Code
- `pnpm dev` - Start dev server (port 4321 exposed)
- `./setup.sh` - Pull templates
- Any other project commands

## Container Features

### Dangerous Mode

The container is configured with `CLAUDE_DANGEROUS_MODE=true`, which allows Claude to:
- Execute commands without additional confirmation
- Modify files more freely
- Perform system operations with fewer restrictions

**Warning**: Only use this in isolated development environments, not in production.

### Volume Mounts

The setup mounts:
- **Source code**: Live reload during development
- **node_modules**: Named volume to avoid host/container conflicts
- **Claude config**: `~/.claude` persists your Claude settings

### Environment Variables

Set these in a `.env` file or export before running:

```bash
ANTHROPIC_API_KEY=your_api_key_here
```

## Typical Workflow

```bash
# 1. Set environment variables
export ANTHROPIC_API_KEY=your_key
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)

# 2. Run Claude in the container (dangerous mode)
docker compose run --rm claude claude

# 3. Let Claude make changes (changes persist to your local filesystem with correct permissions)

# 4. Exit container and test changes locally
# (Ctrl+D or type exit)
pnpm dev
```

## Other Commands

```bash
# Rebuild container after Dockerfile changes
docker compose build

# Run specific commands in container
docker compose run --rm claude pnpm dev
docker compose run --rm claude ./setup.sh [args]
```

## Troubleshooting

### Claude API key not working
```bash
# Verify the key is set
docker compose run --rm claude env | grep ANTHROPIC_API_KEY

# Re-export and try again
export ANTHROPIC_API_KEY=your_api_key_here
docker compose run --rm claude
```

### File permission issues
The container is configured to run as your user automatically via `USER_ID` and `GROUP_ID` environment variables. If you're still experiencing permission issues:

```bash
# Verify the environment variables are set
echo $USER_ID $GROUP_ID

# They should match your user ID
id -u  # Should match USER_ID
id -g  # Should match GROUP_ID

# If not set, export them
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)

# Rebuild the container to apply the correct permissions
docker compose build --build-arg USER_ID=$(id -u) --build-arg GROUP_ID=$(id -g)
```

### Port 4321 conflict
If Claude starts the dev server inside the container and port 4321 is already in use:
```bash
# Change the port mapping in docker compose.yml
ports:
  - "3000:4321"  # Use port 3000 on host instead
```

## Security Notes

This setup is designed for **local development only**. The "dangerous mode" configuration:
- **Disables safety checks** in Claude Code
- **Allows unrestricted file system access** within the container
- **Should NEVER be used in production** or shared environments
- Provides isolation from your host system while giving Claude more freedom

### Why Use This?

The containerized approach lets you:
- Run Claude with minimal restrictions in a sandboxed environment
- Protect your host system while giving Claude extensive permissions
- Easily reset/rebuild if something goes wrong
- Experiment with risky operations safely

Keep the container isolated and do not expose it to networks or share the setup beyond local development.
