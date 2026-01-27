# Mermaid to PNG Converter - MCP Server

This Docker service provides an MCP (Model Context Protocol) server that converts Mermaid diagrams to PNG images.

## Setup

1. **Build and start the container:**
```bash
docker-compose up -d mermaid-mcp
```

2. **Verify the container is running:**
```bash
docker ps | grep mcp-mermaid
```

## Usage

The MCP server provides two tools:

### 1. `convert_mermaid_to_png`
Convert Mermaid diagram content directly to PNG.

**Parameters:**
- `mermaid_content` (string, required): The Mermaid diagram content
- `output_filename` (string, required): The output PNG filename (e.g., 'diagram.png')

**Example:**
```json
{
  "mermaid_content": "flowchart TD\n    A[Start] --> B[End]",
  "output_filename": "my-diagram.png"
}
```

### 2. `convert_mermaid_file_to_png`
Convert an existing Mermaid file (.mmd) to PNG.

**Parameters:**
- `input_file` (string, required): Path to the input .mmd file
- `output_filename` (string, optional): Output PNG filename (defaults to input filename with .png extension)

**Example:**
```json
{
  "input_file": "/app/diagrams/example.mmd",
  "output_filename": "example-output.png"
}
```

## Manual Testing

You can test the conversion manually:

```bash
# Convert your existing mermaid file
docker exec -it mcp-mermaid mmdc -i /app/diagrams/Mermaid\ Chart\ -\ Create\ complex,\ visual\ diagrams\ with\ text.-2026-01-22-105509.mmd -o /app/diagrams/output.png -b transparent
```

## Output Location

All converted PNG files are saved to the `diagrams/` directory in your project, which is mounted as a volume in the container.

## Features

- Transparent background for PNG output
- Automatic error handling
- MCP protocol support for LLM integration
- Volume-mounted diagrams directory for easy access

## Troubleshooting

If conversion fails:

1. Check container logs:
```bash
docker logs mcp-mermaid
```

2. Verify Mermaid CLI is installed:
```bash
docker exec -it mcp-mermaid mmdc --version
```

3. Test Chromium:
```bash
docker exec -it mcp-mermaid chromium --version
```
