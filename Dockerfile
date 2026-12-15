FROM quay.io/jupyter/scipy-notebook:2026-12-15@sha256:d443003a44969426baa8f7cd04e5fd3d653889dd594fbb4fdb7b45d5d13871f2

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
