FROM python:3.12-slim

WORKDIR /app

RUN useradd --create-home appuser \
    && mkdir -p /out \
    && chown -R appuser:appuser /app /out

COPY logsum.py .

USER appuser

ENTRYPOINT ["python3", "logsum.py"]
