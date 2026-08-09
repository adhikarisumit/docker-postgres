FROM postgres:16-alpine

# Optional: install extra tools inside the image
RUN apk add --no-cache bash

# Copy init scripts (run once on first startup when data dir is empty)
COPY initdb/ /docker-entrypoint-initdb.d/

# Optional: custom postgres config
# COPY postgresql.conf /etc/postgresql/postgresql.conf

 