FROM docker.io/python:3-slim-trixie@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
WORKDIR /usr/src/app
COPY pyproject.toml ./
COPY finance_exporter ./finance_exporter
# Nothing installs at run time, and pip's vendored urllib3 and msgpack would fail the scan
# gate.
RUN pip3 install --no-cache-dir . && pip3 uninstall -y pip
ENV CONFIG '/usr/src/app/finance-exporter.yaml'
ENV OPTS ''
CMD ["sh", "-c", "finance-exporter -f ${CONFIG} ${OPTS}"]
