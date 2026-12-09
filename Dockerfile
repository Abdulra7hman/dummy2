# Stage 1: obfuscate
FROM python:3.11-slim AS builder
WORKDIR /src
RUN pip install pyarmor
COPY main.py .
RUN pyarmor gen -O /out main.py

# Stage 2: runtime
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY --from=builder /out .
EXPOSE 2323
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "2323"]