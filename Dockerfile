FROM python:3.12-slim-trixie AS builder

# Remove PostgreSQL dependencies - not needed for SQLite
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install uv
RUN pip install uv

# Install Python dependencies with uv
COPY requirements.txt .

RUN uv pip install --system -r requirements.txt

# --- Runtime stage ---
FROM python:3.12-slim-trixie AS runner

# Remove PostgreSQL dependencies - not needed for SQLite
# No additional packages needed for runtime

WORKDIR /app

# Create a non-root user and group for security
RUN addgroup --system app && adduser --system --ingroup app app

# Copy installed dependencies
COPY --from=builder /usr/local/ /usr/local/

# Copy application code with correct permissions for the non-root user
COPY --chown=app:app . .

# Switch to the non-root user
USER app

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "20000"]
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "20000"]
