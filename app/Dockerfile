FROM python:3.12-slim AS build
WORKDIR /src
COPY main.py .
RUN python -m py_compile main.py
FROM python:3.12-slim
RUN useradd -u 10001 app
WORKDIR /app
COPY --from=build /src/main.py .
USER 10001
EXPOSE 8080
HEALTHCHECK CMD python -c "import urllib.request;urllib.request.urlopen('http://localhost:8080/health')"
CMD ["python","main.py"]
