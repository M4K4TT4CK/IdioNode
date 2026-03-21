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

## What Is This?

IdioNode runs an AI chatbot on your own computer. No internet connection required after setup, no accounts, no subscription, no data sent anywhere.

You get a chat interface in your browser — like ChatGPT, but running locally on your machine — powered by open-source AI models.

| Feature | Details |
|---|---|
| 🤖 Local LLM | Runs any Ollama-supported model locally |
| 🔌 OpenAI-compatible API | Drop-in replacement for OpenAI API calls |
| 💬 Browser Chat UI | Open WebUI at `http://localhost:3000` |
| 💾 Persistent Data | Models and chat history stored in `./data` |
| 🔒 Private | Nothing leaves your machine |
| 🌐 Tailscale | Optionally expose over your private Tailscale network |

<p align="center">
  <img src="assets/features.svg" alt="Features" width="720"/>
</p>

---

## Requirements

- 8GB RAM or more (16GB recommended for larger models)
- ~3GB free disk space for the default model
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) — the only software you need to install

Docker is what runs IdioNode on your machine. Once it's installed and open, everything else is handled for you.

---

## Step 1 — Install Docker Desktop

1. Go to [https://www.docker.com/products/docker-desktop/](https://www.docker.com/products/docker-desktop/)
2. Download the version for your operating system (Mac, Windows, or Linux)
3. Run the installer and follow the steps
4. Open Docker Desktop from your Applications or Start Menu
5. Wait for it to finish starting — there will be a whale icon in your system tray or menu bar when it's ready

Docker Desktop needs to be running any time you use IdioNode.

---

## Step 2 — Download IdioNode

**Option A — Download as a ZIP (no Git required):**

1. Go to the IdioNode GitHub page
2. Click the green **Code** button near the top right
3. Click **Download ZIP**
4. Find the ZIP file in your Downloads folder
5. Unzip it — on Mac, double-click it; on Windows, right-click and choose "Extract All"
6. Move the resulting `IdioNode-main` folder somewhere easy to find, like your Desktop or Documents

**Option B — Clone with Git:**

```bash
git clone https://github.com/you/IdioNode
```

---

## Step 3 — Open a Terminal

**Mac:** Press `Cmd + Space`, type `Terminal`, press Enter

**Windows:** Press the Windows key, type `PowerShell`, press Enter

**Linux:** Open your terminal as usual

---

## Step 4 — Navigate to the IdioNode Folder

Use the `cd` command to move into the folder you downloaded. For example, if it's on your Desktop:

Mac/Linux:
```bash
cd ~/Desktop/IdioNode-main
```

Windows (PowerShell):
```powershell
cd ~\Desktop\IdioNode-main
```

You can also type `cd ` followed by a space, then drag the folder into the terminal window — it will fill in the path automatically.

To confirm you're in the right place, run `ls` (Mac/Linux) or `dir` (Windows). You should see files like `init.sh`, `docker-compose.yml`, and `README.md`.

---

## Step 5 — Start IdioNode

**Mac / Linux:**
```bash
./init.sh
```

**Windows (PowerShell):**
```powershell
bash init.sh
```

If you get a "permission denied" error on Mac/Linux, run this first:
```bash
chmod +x init.sh
```

On first run, Docker will download its dependencies and the AI model (~2GB for the default). This can take 5–15 minutes depending on your connection. After that, startup takes seconds.

---

## Step 6 — Open the Chat

Once running, open your browser and go to:

```
http://localhost:3000
```

---

## Stopping and Starting

Stop IdioNode:
```bash
docker compose down
```

Start it again:
```bash
./init.sh
```

Models and chat history are saved in the `data` folder and persist between restarts.

---

## Changing the Model

The default model is `llama3.2`. To use a different one, open the `.env` file in any text editor (Notepad, TextEdit, VS Code, etc.) and change this line:

```bash
OLLAMA_MODEL=llama3.2
```

Then restart with `./init.sh`.

### Recommended Models

| Model | Size | Best For |
|---|---|---|
| `llama3.2` | ~2GB | Default — good balance of speed and quality |
| `llama3.2:1b` | ~1.3GB | Low memory machines (4–8GB RAM) |
| `mistral` | ~4GB | Stronger reasoning (8GB+ RAM) |
| `llama3.1:8b` | ~5GB | Best quality (16GB+ RAM) |

Full model list: [ollama.com/library](https://ollama.com/library)

If you're unsure, start with `llama3.2`. If it's slow on your machine, switch to `llama3.2:1b`.

---

## Tailscale (Optional)

To access IdioNode from other devices on your network, install [Tailscale](https://tailscale.com), get your Tailscale IP (looks like `100.x.x.x`), and add it to `.env`:

```bash
TAILSCALE_IP=100.x.x.x
```

Restart with `./init.sh`. Any device on your Tailscale network can then reach:

```
http://<TAILSCALE_IP>:3000       # Chat UI
http://<TAILSCALE_IP>:11434      # Ollama API
```

Leave `TAILSCALE_IP` blank to keep everything local.

---

## Managing Models

To list installed models and remove ones you no longer want:

```bash
./init.sh --cleanup
```

---

## Architecture

<p align="center">
  <img src="assets/IdioNode.svg" alt="UML 2.5 Deployment Diagram"/>
</p>

---

## API Access

IdioNode exposes two endpoints:

### Ollama Native API
```
http://localhost:11434
```

### OpenAI-Compatible API
```
http://localhost:11434/v1
```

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

All data lives in `./data` on your machine, not inside Docker:

```
data/
├── models/       # Ollama model weights (persists across restarts)
├── webui/        # Open WebUI chat history and settings
└── app/          # Application conversation data
```

The `./data` folder is gitignored and stays local to your machine.

---

## Ports

| Port | Service | Bound to |
|---|---|---|
| `3000` | Open WebUI (browser chat) | `TAILSCALE_IP` or `localhost` |
| `11434` | Ollama API + OpenAI-compatible endpoint | `TAILSCALE_IP` or `localhost` |

---

## Troubleshooting

**Containers won't start**
Make sure Docker Desktop is open and fully started (the whale icon should be steady). Then:
```bash
docker compose down && ./init.sh
```

**Chat UI is blank or won't load**
The services take a moment to be ready after startup. Wait 30–60 seconds, then refresh `http://localhost:3000`.

**Model is slow**
- Close other applications to free up memory
- Switch to a smaller model: edit `.env` and set `OLLAMA_MODEL=llama3.2:1b`
- Check memory usage: `docker stats`

**Port already in use**
Something else is using port `3000` or `11434`. Stop the conflicting service or change the ports in `docker-compose.yml`.

**Start fresh**
```bash
docker compose down
rm -rf ./data/models
./init.sh
```

---

## License

GPL v3
