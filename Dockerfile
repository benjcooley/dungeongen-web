FROM python:3.12-slim

# Install system dependencies for Skia
RUN apt-get update && apt-get install -y --no-install-recommends \
    libfontconfig1 \
    libgl1-mesa-glx \
    libgl1-mesa-dri \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy WSGI entry point
COPY wsgi.py .

# Expose port
ENV PORT=5050
EXPOSE 5050

# Run with gunicorn
CMD gunicorn -b 0.0.0.0:$PORT -w 2 --timeout 120 wsgi:application

