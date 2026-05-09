FROM python:3.10-slim

WORKDIR /app

# Копіюємо requirements.txt окремо, щоб кешувати встановлення залежностей
COPY requirements.txt .

# Встановлюємо лише Python-пакети без важких системних бібліотек
RUN pip install --no-cache-dir -r requirements.txt

# Копіюємо решту файлів проекту
COPY . .

EXPOSE 5000

# Запуск Flask-додатка
CMD ["python", "app.py"]