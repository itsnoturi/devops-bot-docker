FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY dev.py .

EXPOSE 8501

CMD ["streamlit","run","dev.py","--server.address=0.0.0.0"]

