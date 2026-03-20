#FROM python:3.9-alpine
#LABEL authors="zoleg"
#RUN mkdir /app
#ADD .. /app
#WORKDIR /app
#CMD ["python", "main.py"]
FROM python:3.9-alpine
LABEL authors="zoleg"
RUN mkdir /app
ADD .. /app
WORKDIR /app
RUN pip install -r requirements.txt
CMD ["python","app.py"]