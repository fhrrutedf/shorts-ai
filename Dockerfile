# Multi-stage build for ViralClipAI

# Stage 1: Build Frontend
FROM node:18-alpine AS frontend-builder
WORKDIR /app/dashboard
COPY dashboard/package*.json ./
RUN npm ci
COPY dashboard/ ./
RUN npm run build

# Stage 2: Python Backend
FROM python:3.11-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy Python requirements
COPY openshorts/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend code
COPY openshorts/ .

# Copy built frontend from stage 1
COPY --from=frontend-builder /app/dashboard/dist ./static

# Environment variables
ENV PORT=8000
ENV STATIC_DIR=/app/static

# Expose port
EXPOSE 8000

# Run the application
CMD uvicorn app:app --host 0.0.0.0 --port $PORT
