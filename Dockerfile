FROM python:3.14.10-slim@sha256:f57c4c23b985d95deea5bc5249e2f9c8a512b4cc9d5d3fd31900cbd2f5f0a604
WORKDIR /app
COPY requirements.lock requirements-build.lock pyproject.toml README.md LICENSE ./
COPY src ./src
COPY tools/check_lock.py ./tools/check_lock.py
RUN python tools/check_lock.py \
    && python -m pip install --no-cache-dir --require-hashes -r requirements.lock -r requirements-build.lock \
    && python -m pip install --no-cache-dir --no-index --no-deps --no-build-isolation . \
    && python -m pip check
COPY examples ./examples
USER 65532:65532
CMD ["ha-scenario", "run", "examples/presence_timeout.json"]
