FROM madebytimo/base

RUN apt update -qq && apt install -y -qq ddclient \
    && rm -rf /var/lib/apt/lists/* \
    \
    && rm /etc/ddclient.conf

COPY files/healthcheck.sh files/run-ddclient.sh /usr/local/bin/

ENV DOMAIN=""
ENV INTERVAL="5m"
ENV IP_SERVICE="https://ip4only.me/api/"
ENV PASSWORD=""
ENV PROTOCOL="dyndns2"
ENV SERVER=""
ENV USERNAME=""

USER user
CMD [ "run-ddclient.sh" ]

HEALTHCHECK CMD [ "healthcheck.sh" ]

LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.source="https://github.com/mbT-Infrastructure/docker-ddclient"
