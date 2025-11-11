# Base image
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Copy dependency list
COPY requirements.txt .

# Install dependencies
RUN pip install -r requirements.txt

# Copy all app files
COPY . .

# Expose port
EXPOSE 5000

# Run application
CMD ["python3", "app.py"]
