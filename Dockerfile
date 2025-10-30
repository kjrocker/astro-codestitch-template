# Use Node.js LTS as base image
FROM node:22-slim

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

# Set working directory
WORKDIR /app

# Copy package files first for better caching
COPY package.json pnpm-lock.yaml* ./

# Install dependencies
RUN pnpm install --frozen-lockfile

# Copy the rest of the application
COPY . .

# Expose Astro dev server port
EXPOSE 4321

# Set environment variables for more permissive Claude operations
ENV CLAUDE_DANGEROUS_MODE=true
ENV NODE_ENV=development

# Default command - bash
CMD ["bash"]
