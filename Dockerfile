# Unpack Dart Sass on the build machine's own architecture: tar in Ubuntu 26.04
# fails under x86 emulation on Apple Silicon.
FROM --platform=$BUILDPLATFORM ubuntu:26.04 AS sass
RUN apt-get update && apt-get install -y curl
RUN curl -fsSL https://github.com/sass/dart-sass/releases/download/1.97.3/dart-sass-1.97.3-linux-x64.tar.gz -o /tmp/sass.tar.gz \
    && tar -xzf /tmp/sass.tar.gz -C /opt

FROM ubuntu:26.04

RUN \
  apt-get update && \
  apt-get install -y build-essential && \
  apt-get install -y python3-dev && \
  apt-get install -y software-properties-common && \
  apt-get install -y python3-pip && \
  apt-get install -y python3-venv && \
  apt-get install -y libssl-dev && \
  apt-get install -y nginx && \
  apt-get install -y curl

COPY --from=sass /opt/dart-sass /usr/local/dart-sass
RUN ln -s /usr/local/dart-sass/sass /usr/local/bin/sass

COPY ./nginx.conf /etc/nginx
COPY ./app/ /opt/app

WORKDIR /opt/app

ENV VIRTUAL_ENV=/opt/venv
RUN python3 -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

RUN pip install --upgrade pip
RUN pip install -r ./requirements.txt

RUN python clear_page_cache.py && \
  python build_page_cache.py

CMD ["sh", "./scripts/start.sh"]
