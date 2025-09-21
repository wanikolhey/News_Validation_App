# 1. Start from a lightweight official Python base image.
FROM python:3.10-slim

# 2. Set the working directory inside the container to /app.
WORKDIR /app

# 3. Use the system's package manager (apt-get) to install the Tesseract-OCR engine.
# This is the most critical step for your OCR functionality.
RUN apt-get update && apt-get install -y tesseract-ocr

# 4. Copy the list of Python package requirements into the container.
COPY requirements.txt .

# 5. Install all the Python packages specified in the requirements file.
RUN pip install --no-cache-dir -r requirements.txt

# 6. Copy the rest of your application's source code (e.g., main.py) into the container.
COPY . .

# 7. Specify the command to run when the container starts.
# This starts the uvicorn server to serve your FastAPI application.
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]