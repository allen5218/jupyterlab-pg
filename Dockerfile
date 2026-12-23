FROM quay.io/jupyter/scipy-notebook:2026-12-22@sha256:59a657e906c9ea8133c2f8cfd86d12978109ab0b2c964235deb3c7eff9a57d5f

USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        postgresql-client \
        tmux \
    && rm -rf /var/lib/apt/lists/*
USER ${NB_UID}

RUN pip install --no-cache-dir \
    "psycopg[binary]" \
    sqlalchemy \
    jupysql \
    pgcli
