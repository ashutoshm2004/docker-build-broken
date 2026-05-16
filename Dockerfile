FROM python:3.11

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

COPY config/production.yml .

COPY . .

CMD ["python", "app.py"]



# The failure is:

# config/production.yml does not exist

# So Docker build fails predictably.