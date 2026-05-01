FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Install system deps
RUN apt-get update && apt-get install -y git

# Copy files
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# Expose port
EXPOSE 7860

# Start server
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "7860"]