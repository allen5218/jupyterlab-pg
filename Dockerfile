FROM quay.io/jupyter/scipy-notebook:2026-12-03@sha256:335e171343034e5fcd477e03dde03aad5a56d3b1c84f49d457332a605bce29c9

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
