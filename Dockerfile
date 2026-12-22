# 1. Base Image
FROM python:3.10-slim

# 2. Install dependencies first (cached while requirements.txt does not change)
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 3. Copy the app
COPY . .

# 4. Run
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
