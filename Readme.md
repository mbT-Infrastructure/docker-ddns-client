# DDNS client image

This image contains a fully via environment variables configurable dynamic DNS client.

It uses `ddclient` to update the dynamic DNS entries.

Currently only IPv4 is configurable. Please create a feature request if you need IPv6.

## Installation

1. Pull from [Docker Hub], download the package from [Releases] or build using `builder/build.sh`

## Usage

### Environment variables

-   `DOMAIN`
    -   The domain to update
-   `INTERVAL`
    -   Frequency at which the ip is checked, default `5m`.
-   `IP_SERVICE`
    -   Web-based IP discovery service to use, default: `https://ip4only.me/api/`.
-   `PROTOCOL`
    -   The update protocol to use, default `dyndns2`.
-   `SERVER`
    -   DDNS server host to update DNS information on.
-   `USERNAME`
    -   Username used to log in to the dynamic DNS service.
-   `PASSWORD`
    -   Password used to log in to the dynamic DNS service.

## Development

To build run the docker container for development execute:

```bash
docker compose --file docker-compose-dev.yaml up --build
```

[Docker Hub]: https://hub.docker.com/r/madebytimo/ddns-client
[Releases]: https://github.com/mbT-Infrastructure/docker-ddns-client/releases
