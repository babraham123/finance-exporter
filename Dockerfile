FROM docker.io/python:3-slim-trixie@sha256:b70a7fb3e60ceaf202ec9643be7d05cfddd334840ec58c54cda64242d743e41d
WORKDIR /usr/src/app
COPY pyproject.toml ./
COPY finance_exporter ./finance_exporter
# Nothing installs at run time, and pip's vendored urllib3 and msgpack would fail the scan
# gate.
RUN pip3 install --no-cache-dir . && pip3 uninstall -y pip
ENV CONFIG '/usr/src/app/finance-exporter.yaml'
ENV OPTS ''
CMD ["sh", "-c", "finance-exporter -f ${CONFIG} ${OPTS}"]
