# Use an official Python runtime as base image
FROM python:3.9-slim

# Set working directory inside container
WORKDIR /app

# Copy dependency file first (for better caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY app.py .

# Make port 5000 available
EXPOSE 5000

# Run the app
CMD ["python", "app.py"]