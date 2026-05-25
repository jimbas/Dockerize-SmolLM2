# SmolLM2 1.7B Instruct — llama.cpp Server

Dockerized inference server for [SmolLM2-1.7B-Instruct](https://huggingface.co/QuantFactory/SmolLM2-1.7B-Instruct-GGUF) (Q4_K_M quant) powered by [llama.cpp](https://github.com/ggml-org/llama.cpp).

The model is downloaded at build time, so the resulting image is self-contained.

## Build

```bash
docker build -t smollm2-server .
```

> Build will download the model (~1 GB) from Hugging Face. Ensure a stable internet connection.

## Run

```bash
docker run -p 8000:8000 smollm2-server
```

The server will be available at `http://localhost:8000`.

## API

The server exposes the llama.cpp HTTP API:

| Endpoint | Description |
|---|---|
| `POST /completion` | Generate a completion |
| `POST /chat/completions` | OpenAI-compatible chat completions |
| `GET /health` | Health check |

### Example

```bash
curl http://localhost:8000/completion \
  -H "Content-Type: application/json" \
  -d '{"prompt": "Hello, who are you?", "n_predict": 128}'
```

## Configuration

| ENV | Default | Description |
|---|---|---|
| `MODEL_PATH` | `/models/model.gguf` | Path to the GGUF model inside the container |

Default server flags (overridable via `CMD`):

| Flag | Value | Description |
|---|---|---|
| `--host` | `0.0.0.0` | Listen on all interfaces |
| `--port` | `8000` | HTTP port |
| `-c` | `4096` | Context size (tokens) |

To override, pass flags directly:

```bash
docker run -p 8000:8000 smollm2-server -m /models/model.gguf --host 0.0.0.0 --port 8000 -c 8192 --n-gpu-layers 35
```

## Model

| Property | Value |
|---|---|
| Model | SmolLM2-1.7B-Instruct |
| Quantization | Q4_K_M |
| Source | QuantFactory on Hugging Face |
| File | `SmolLM2-1.7B-Instruct.Q4_K_M.gguf` |
