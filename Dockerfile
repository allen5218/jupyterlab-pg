FROM quay.io/jupyter/scipy-notebook:2026-12-07@sha256:f0e5673fea90aeef9e25b8740bca9966cc9e773eed171ff5c4bb27c4eb640f21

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
