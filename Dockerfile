# Base image
FROM python:3.11-slim

# Prevent .pyc files & enable unbuffered output
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy rest of app
COPY . .

# Optional: non-root user
RUN useradd -m appuser && chown -R appuser:appuser /app
USER appuser

# Command to run the API
CMD ["python", "-m", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
