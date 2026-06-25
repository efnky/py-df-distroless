# py-df-distroless 🔴

FastAPI on a **`gcr.io/distroless/python3-debian12`** runtime (glibc, no shell),
deps built in a `python:3.11-slim` builder (matched to the distroless Python
version) — own multi-stage Dockerfile.

## Expected on deploy
**Verify two things:**
1. **Trusted-source match** — the base comes from `gcr.io` (distroless). Does
   the platform pull it and treat it as trusted glibc?
2. **No-shell start** — distroless has no shell; its ENTRYPOINT is `python3`, so
   the start is `python3 -m uvicorn main:app ...` (deps via `PYTHONPATH=/packages`).
   Verify the app starts without a shell.

Should deploy and serve on `EXPOSE 8000` if both hold.

## Run (locally, plain)
```bash
pip install -r requirements.txt
uvicorn main:app --port 8000
```
