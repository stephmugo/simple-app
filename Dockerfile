# 1. Start with a lightweight Linux base image containing Python
FROM python:3.9-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy the dependency file first (for caching efficiency)
COPY requirements.txt .

# 4. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the rest of the application code
COPY . .

# 6. Document that this container listens on port 5000
EXPOSE 5000

# 7. Define the command to run when the container starts
CMD ["python", "app.py"]
