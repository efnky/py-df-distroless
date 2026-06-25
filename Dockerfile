# --- builder: install deps into a target dir (Python 3.11 to match distroless) ---
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir --target=/packages -r requirements.txt
COPY . .

# --- runtime: distroless python3 (glibc, no shell, ENTRYPOINT=python3) ---
FROM gcr.io/distroless/python3-debian12 AS runner
WORKDIR /app
COPY --from=builder /packages /packages
COPY --from=builder /app /app
ENV PYTHONPATH=/packages

EXPOSE 8000
# distroless ENTRYPOINT is python3, so this runs: python3 -m uvicorn main:app ...
CMD ["-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
