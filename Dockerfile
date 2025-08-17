FROM python:3.12-alpine

WORKDIR /app

COPY . /app

RUN python -m pip install -r requirements.txt && python -m pip install --upgrade pip

RUN python babyshop_app/manage.py makemigrations && python babyshop_app/manage.py migrate

EXPOSE 8000

ENTRYPOINT ["/bin/sh", "-c", "python babyshop_app/manage.py runserver 0.0.0.0:8000"]
