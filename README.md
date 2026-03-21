# IdioNode

<p align="center">
  <img src="assets/logo.svg" alt="IdioNode" width="600"/>
</p>

> Idio - "One's own" + Node - "AI": A portable, self-contained local AI runtime. Run a private LLM on your machine with a browser chat UI and an OpenAI-compatible API — no data leaves your machine.

![macOS](https://img.shields.io/badge/macOS-000000?style=flat&logo=apple&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D4?style=flat&logo=windows&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat&logo=linux&logoColor=black)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)
![Ollama](https://img.shields.io/badge/Ollama-000000?style=flat&logo=ollama&logoColor=white)
![OpenAI Compatible](https://img.shields.io/badge/OpenAI--compatible-412991?style=flat&logo=openai&logoColor=white) 
![Tailscale](https://img.shields.io/badge/Tailscale-242424?style=flat&logo=tailscale&logoColor=white)
![License: GPLv3](https://img.shields.io/badge/License-GPLv3-green?style=flat)

---

## What It Does

<p align="center">
  <img src="assets/features.svg" alt="Features" width="720"/>
</p>

| Feature | Details |
|---|---|
| 🤖 Local LLM | Runs any Ollama-supported model locally |
| 🔌 OpenAI-compatible API | Drop-in replacement for OpenAI API calls |
| 💬 Browser Chat UI | Open WebUI at `http://localhost:3000` |
| 💾 Persistent Data | Models and chat history stored in `./data` |
| 🔒 Private | Nothing leaves your machine |
| 🌐 Tailscale | Optionally expose over your private Tailscale network |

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

### Tailscale (optional)

By default, ports bind to `localhost` (localhost only). To expose IdioNode across your [Tailscale](https://tailscale.com) network, set your Tailscale IP in `.env`:

```bash
TAILSCALE_IP=100.x.x.x   # your machine's Tailscale IP
```

Once set, services are accessible from any device on your Tailnet:

```
http://<TAILSCALE_IP>:3000       # Chat UI
http://<TAILSCALE_IP>:11434      # Ollama API
http://<TAILSCALE_IP>:11434/v1   # OpenAI-compatible API
```

Leave `TAILSCALE_IP` blank to keep everything local.

### Recommended Models

| Model | Size | Best For |
|---|---|---|
| `llama3.2` | ~2GB | Default, great balance of speed and quality |
| `llama3.2:1b` | ~1.3GB | Low memory machines |
| `mistral` | ~4GB | Stronger reasoning (8GB+ RAM recommended) |
| `llama3.1:8b` | ~5GB | Best quality (16GB+ RAM recommended) |

Full model list: [ollama.com/library](https://ollama.com/library)

---

## Architecture

<p align="center">
  <img src="assets/IdioNode.svg" alt="UML 2.5 Deployment Diagram"/>
</p>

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

| Port | Service | Bound to |
|---|---|---|
| `3000` | Open WebUI (browser chat) | `TAILSCALE_IP` or `localhost` |
| `11434` | Ollama API + OpenAI-compatible endpoint | `TAILSCALE_IP` or `localhost` |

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

GPL v3