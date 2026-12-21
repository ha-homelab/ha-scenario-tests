FROM python:3.14.11-slim@sha256:f184ac0582d6fbb935f7398493e0e2dc0a378afb0ee0ce9fe9cf42529e419f76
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
