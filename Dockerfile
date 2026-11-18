FROM python:3.11-slim
WORKDIR /app
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade "setuptools>=78.1.1" "wheel>=0.46.2" "jaraco.context>=6.1.0" && \
    pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
