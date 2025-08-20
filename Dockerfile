FROM python:3.12-slim-trixie AS builder

RUN apt-get update && apt-get install -y \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install uv
RUN pip install uv

# Install Python dependencies with uv
COPY requirements.txt .

RUN uv pip install --system -r requirements.txt

# --- Runtime stage ---
FROM python:3.12-slim-trixie AS runner

RUN apt-get update && apt-get install -y \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy installed dependencies
COPY --from=builder /usr/local/ /usr/local/

COPY . .

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "20000"]
