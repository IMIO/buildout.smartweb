FROM harbor.imio.be/common/plone-base:6.2.4 AS builder

LABEL maintainer="Benoît Suttor <benoit.suttor@imio.be>"
ENV PIP=26.3 \
  ZC_BUILDOUT=6.1.0 \
  SETUPTOOLS=84.2.1 \
  WHEEL=0.48.0 \
  PLONE_MAJOR=6.2 \
  PLONE_VERSION=6.2.4 \
  PY_SPY=0.4.0

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
  build-essential \
  gcc \
  git \
  libbz2-dev \
  libc6-dev \
  libffi-dev \
  libjpeg62-dev \
  libopenjp2-7-dev \
  libmemcached-dev \
  libpcre2-dev \
  libpq-dev \
  libreadline-dev \
  libssl-dev \
  libxml2-dev \
  libxslt1-dev \
  python3-dev \
  python3-pip \
  wget \
  zlib1g-dev \
  && pip3 install --no-cache-dir pip==$PIP setuptools==$SETUPTOOLS zc.buildout==$ZC_BUILDOUT py-spy==$PY_SPY --break-system-packages

WORKDIR /plone

COPY --chown=imio *.cfg /plone/
COPY --chown=imio scripts /plone/scripts

RUN su -c "buildout -c prod.cfg -t 30 -N" -s /bin/sh imio


FROM harbor.imio.be/common/plone-base:6.2.4
ENV PIP=26.3 \
  ZC_BUILDOUT=6.1.0 \
  SETUPTOOLS=84.2.1 \
  WHEEL=0.48.0 \
  PLONE_MAJOR=6.2 \
  PLONE_VERSION=6.2.4 \
  HOSTNAME_HOST=local \
  PROJECT_ID=smartweb \
  PLONE_EXTENSION_IDS=plone.app.caching:default,plonetheme.barceloneta:default,imio.smartweb.policy:default \
  DEFAULT_LANGUAGE=fr \
  OTEL_SERVICE_NAME=smartweb \
  OTEL_PYTHON_WSGI_EXCLUDED_URLS='^/ok$,[+]{2}(webresource|resource|plone|theme)[+]{2}' \
  OTEL_TRACES_SAMPLER=parentbased_traceidratio \
  OTEL_TRACES_SAMPLER_ARG=0.1

VOLUME /data/blobstorage
WORKDIR /plone

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
  libjpeg62 \
  libmemcached11t64 \
  libopenjp2-7 \
  libpq5 \
  libtiff5-dev \
  libxml2-16 \
  libxslt1.1 \
  lynx \
  poppler-utils \
  rsync \
  wget \
  wv \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*
RUN curl -L https://github.com/Yelp/dumb-init/releases/download/v1.2.5/dumb-init_1.2.5_amd64.deb > /tmp/dumb-init.deb && dpkg -i /tmp/dumb-init.deb && rm /tmp/dumb-init.deb
COPY --from=builder /usr/local/bin/py-spy /usr/local/bin/py-spy
COPY --chown=imio --from=builder /plone .
COPY --from=builder /usr/local/lib/python3.14/dist-packages /usr/local/lib/python3.14/dist-packages
COPY --chown=imio docker-initialize.py docker-entrypoint.sh /

# hadolint ignore=DL3066
USER imio
EXPOSE 8080
# hadolint ignore=DL3025
HEALTHCHECK --interval=15s --timeout=10s --start-period=20s --retries=5 \
  CMD wget -q http://127.0.0.1:8080/ok -O - | grep OK || exit 1

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["console"]
