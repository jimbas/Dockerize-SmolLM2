FROM ghcr.io/ggml-org/llama.cpp:server
WORKDIR /models
RUN curl -L -o model.gguf "https://huggingface.co/QuantFactory/SmolLM2-1.7B-Instruct-GGUF/resolve/main/SmolLM2-1.7B-Instruct.Q4_K_M.gguf"
EXPOSE 8000
ENV MODEL_PATH="/models/model.gguf"
ENTRYPOINT ["/app/llama-server"]
CMD ["-m", "/models/model.gguf", "--host", "0.0.0.0", "--port", "8000", "-c", "4096"]
