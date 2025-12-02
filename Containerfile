FROM registry.access.redhat.com/ubi9/python-312:9.7-1764607356

# generate requirements.txt
USER 0
COPY pyproject.toml uv.lock .
RUN pip install -U pip && pip install uv

# source code
COPY . .
RUN chown -R 1001:0 ./
USER 1001

# run
EXPOSE 8080
CMD ["uv", "run", "python", "-m", "mcp_weather_server", "--mode", "streamable-http", "--stateless", "--port", "8080"]

