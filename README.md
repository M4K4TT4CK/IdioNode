# IdioNode

Run a local AI model with a chat UI, using [Ollama](https://ollama.com) and [Open WebUI](https://github.com/open-webui/open-webui) — no cloud, no accounts, no data leaving your machine.

## Requirements

- [Docker](https://docs.docker.com/get-docker/)

## Quick start

```bash
./init.sh
```

The script will:
1. Create a `.env` from `.env.example` if one doesn't exist
2. Start the Ollama and Open WebUI containers
3. Pull the configured model if not already downloaded

Once running:

| Interface | URL |
|-----------|-----|
| Chat UI | http://localhost:3000 |
| Ollama API | http://localhost:11434 |
| OpenAI-compatible API | http://localhost:11434/v1 |

## Configuration

Copy `.env.example` to `.env` and set your preferred model:

```bash
OLLAMA_MODEL=llama3.2
```

Browse available models at [ollama.com/library](https://ollama.com/library). Popular options: `mistral`, `llama3.1`, `gemma2`, `phi3`.

## Model management

To remove models you no longer need:

```bash
./init.sh --cleanup
```

This lists installed models and prompts you to remove them one at a time.

## Data

All persistent data is stored locally under `./data/`:

| Path | Contents |
|------|----------|
| `data/models/` | Downloaded Ollama models |
| `data/webui/` | Open WebUI settings and history |

The `data/` directory is gitignored and never committed.

## Stopping

```bash
docker compose down
```
