# Use a lightweight Python image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Install git (useful if the tools need to clone internally)
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Install MCP packages
# 1. Atlassian (Jira/Confluence) - Python package
# 2. Tavily (mcp-tavily) - Python package
# Note: GitHub's official MCP server is Go-based and requires a separate Docker image
RUN pip install --no-cache-dir mcp-atlassian mcp-tavily

# Create a non-root user
RUN useradd -m mcpuser
USER mcpuser

# Keep container alive
CMD ["sleep", "infinity"]