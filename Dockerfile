FROM registry.access.redhat.com/ubi9/ubi-micro:latest

WORKDIR /app
COPY app.py /app

RUN microdnf install -y python3 && microdnf clean all

EXPOSE 8080
ENV PORT=8080

CMD ["python3", "app.py"]

