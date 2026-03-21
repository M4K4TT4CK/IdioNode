# IdioNode

A portable, self-contained local AI setup that runs a large language model on your machine using Docker and Ollama. Designed for developers who want a private, OpenAI-compatible API and a browser-based chat interface — with no data leaving your machine.

---

## What It Does

| Feature | Details |
|---|---|
| 🤖 Local LLM | Runs any Ollama-supported model locally |
| 🔌 OpenAI-compatible API | Drop-in replacement for OpenAI API calls |
| 💬 Browser Chat UI | Open WebUI at `http://localhost:3000` |
| 💾 Persistent Data | Models and chat history stored in `./data` |
| 🔒 Private | Nothing leaves your machine |

---

## Requirements

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- 8GB+ RAM recommended
- ~3GB disk space for default model

---

## Quick Start

```bash
git clone https://github.com/you/IdioNode
cd IdioNode
cp .env.example .env       # optionally edit to change model
./init.sh                  # starts everything, pulls model on first run
```

Then open your browser:

```
http://localhost:3000
```

That's it. You're chatting with a local LLM.

---

## Configuration

Edit `.env` to change the model:

```bash
OLLAMA_MODEL=llama3.2
```

### Recommended Models

| Model | Size | Best For |
|---|---|---|
| `llama3.2` | ~2GB | Default, great balance of speed and quality |
| `llama3.2:1b` | ~1.3GB | Low memory machines |
| `mistral` | ~4GB | Stronger reasoning (8GB+ RAM recommended) |
| `llama3.1:8b` | ~5GB | Best quality (16GB+ RAM recommended) |

Full model list: [ollama.com/library](https://ollama.com/library)

---

## API Access

IdioNode exposes two API endpoints:

### Ollama Native API
```
http://localhost:11434
```

### OpenAI-Compatible API
```
http://localhost:11434/v1
```

Use this with any OpenAI-compatible framework or SDK:

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",
    api_key="ollama",  # required by SDK, ignored by Ollama
)

response = client.chat.completions.create(
    model="llama3.2",
    messages=[{"role": "user", "content": "Hello!"}]
)

print(response.choices[0].message.content)
```

---

## Data Structure

All persistent data lives in `./data` on your machine — never inside the container:

```
data/
├── models/       # Ollama model weights (persists across restarts)
├── webui/        # Open WebUI chat history and settings
└── app/          # Your application's conversation data
```

The `./data` folder is gitignored and stays local to your machine.

---

## Managing Models

List and remove models interactively:

```bash
./init.sh --cleanup
```

This will show all installed models and let you remove them one by one.

---

## Stopping and Starting

```bash
# Stop containers (models are preserved in ./data/models)
docker compose down

# Start again (skips model download if already present)
./init.sh
```

---

## Ports

| Port | Service |
|---|---|
| `3000` | Open WebUI (browser chat) |
| `11434` | Ollama API + OpenAI-compatible endpoint |

---

## Troubleshooting

**Containers won't start**
Make sure Docker Desktop is running, then try:
```bash
docker compose down && ./init.sh
```

**Model is slow**
- Close other applications to free up memory
- Try a smaller model like `llama3.2:1b`
- Check memory usage with `docker stats`

**Port already in use**
Another service is using port `3000` or `11434`. Stop the conflicting service or edit the ports in `docker-compose.yml`.

**Want to start fresh**
```bash
docker compose down
rm -rf ./data/models   # removes downloaded models
./init.sh              # re-downloads everything
```

---

## License
[ADD LATER]