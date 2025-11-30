FROM python:3.11-slim

# Prevent Python from writing .pyc files & enable unbuffered logs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Install system dependencies (if needed for building wheels)
RUN apt-get update && \
    apt-get install -y --no-install-recommends build-essential gcc && \
    rm -rf /var/lib/apt/lists/*

# Copy requirements first for layer caching
COPY requirements.txt /app/

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend source code
COPY . /app

# Expose Flask port
EXPOSE 5001

# Run Flask app
CMD ["python", "app.py"]



# FROM python:3.11-slim-bullseye

# # Avoid writing .pyc files and enable unbuffered stdout/stderr
# ENV PYTHONDONTWRITEBYTECODE=1 \
#     PYTHONUNBUFFERED=1

# WORKDIR /app

# # Install minimal build dependencies
# RUN apt-get update \
#  && apt-get install -y --no-install-recommends build-essential gcc ca-certificates \
#  && rm -rf /var/lib/apt/lists/*

# # Copy requirements and install Python dependencies
# COPY requirements.txt ./
# RUN pip install --no-cache-dir -r requirements.txt

# # Copy backend source code
# COPY . /app

# # Create non-root user and set ownership
# RUN useradd --create-home appuser \
#  && chown -R appuser:appuser /app
# USER appuser

# # Expose Flask port
# EXPOSE 5001

# # Default command
# CMD ["python", "app.py"]
