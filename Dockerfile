# Use an official lightweight Python image
FROM python:3.12-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the requirements file first to leverage Docker cache
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Expose the default Streamlit port
EXPOSE 8501

# Command to run the app
# --server.address=0.0.0.0 is crucial for running inside Docker
CMD ["streamlit", "run", "main.py", "--server.port=8501", "--server.address=0.0.0.0"]