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

# ── CI build failure detected ──────────────────────────────
# Errors from the failing run:
#   2026-05-16T01:30:04.7982885Z #9 ERROR: failed to calculate checksum of ref a8f8c85e-0846-485a-8ac7-2f95cc5801cd::ljllg3qgtl089ncg8smm7quhw: "/config/production.yml": not found
#   2026-05-16T01:30:04.8010449Z ERROR: failed to build: failed to solve: failed to compute cache key: failed to calculate checksum of ref a8f8c85e-0846-485a-8ac7-2f95cc5801cd::ljllg3qgtl089ncg8smm7quhw: "/config/production.yml": not found
#   2026-05-16T01:30:04.8054213Z ##[error]Process completed with exit code 1.
#   2026-05-16T01:30:04.7982861Z #9 ERROR: failed to calculate checksum of ref a8f8c85e-0846-485a-8ac7-2f95cc5801cd::ljllg3qgtl089ncg8smm7quhw: "/config/production.yml": not found
#   2026-05-16T01:30:04.8010441Z ERROR: failed to build: failed to solve: failed to compute cache key: failed to calculate checksum of ref a8f8c85e-0846-485a-8ac7-2f95cc5801cd::ljllg3qgtl089ncg8smm7quhw: "/config/production.yml": not found
#   2026-05-16T01:30:04.8054178Z ##[error]Process completed with exit code 1.
# Review the RUN steps and COPY paths above.
