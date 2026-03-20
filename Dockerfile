#FROM python:3.9-alpine
#LABEL authors="zoleg"
#RUN mkdir /app
#ADD .. /app
#WORKDIR /app
#CMD ["python", "main.py"]

#FROM python:3.9-alpine
#LABEL authors="zoleg"
#RUN mkdir /app
#ADD .. /app
#WORKDIR /app
#RUN pip install -r requirements.txt
#CMD ["python","app.py"]

FROM python:3.9-alpine
# Рабочая директория внутри контейнера
WORKDIR /app
# Копируем зависимости
COPY requirements.txt .
# Устанавливаем зависимости
RUN pip install --no-cache-dir -r requirements.txt
# Копируем проект
COPY . .
# Открываем порт Flask
EXPOSE 5000
# Команда запуска
CMD ["python", "app.py"]