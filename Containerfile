FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    git curl \
    && rm -rf /var/lib/apt/lists/*

RUN pip install uv

WORKDIR /app

EXPOSE 2024

CMD ["uv", "run", "langgraph", "dev", "--no-browser", "--host", "0.0.0.0"]