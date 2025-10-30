# Use Node.js LTS as base image
FROM node:22-slim

# Accept build arguments for user/group ID
ARG USER_ID=1000
ARG GROUP_ID=1000

# Install system dependencies and Claude Code
RUN apt-get update && apt-get install -y \
    curl \
    git \
    bash \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install PNPM globally
RUN npm install -g pnpm

# Install Claude Code CLI
RUN npm install -g @anthropic-ai/claude-code

# Create user with matching host UID/GID to avoid permission issues
RUN groupadd -g ${GROUP_ID} user && \
    useradd -u ${USER_ID} -g ${GROUP_ID} -m -s /bin/bash user && \
    mkdir -p /home/user/.claude && \
    chown -R user:user /home/user

# Set working directory
WORKDIR /app

# Copy package files first for better caching
COPY package.json pnpm-lock.yaml* ./

# Install dependencies as root (npm cache needs root access)
RUN pnpm install --frozen-lockfile

# Give user ownership of /app for runtime operations
RUN chown -R user:user /app

# Expose Astro dev server port
EXPOSE 4321

# Set environment variables for more permissive Claude operations
ENV CLAUDE_DANGEROUS_MODE=true
ENV NODE_ENV=development

# Default command - bash
CMD ["bash"]
