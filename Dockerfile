FROM python:3.14.11-slim@sha256:6d1ef73b35eb9aa9e2e268517bc82e2e8ec7a74dbac397b46c70b020331084d0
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
