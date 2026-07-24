# Base image
FROM python:3.12-slim

# Working directory
WORKDIR /app

# Copy requirements file
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Flask uses port 5000
EXPOSE 5000

# Start the application
CMD ["python", "app.py"]
