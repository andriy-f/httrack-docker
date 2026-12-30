# httrack-docker

This project allows to mirror websites on full speed, without limits using quite recent version of httrack. This tool is intended for internal networks, if you want to mirror website on the web, use different flags (change run command)

## requirements

docker or podman (default)

## basic usage

1. download httrack-3.52.0.tar.gz into directory
2. run `./scripts/build`
3. run `env MIR_WEBSITE_URL=https://example.com ./scripts/run`

modify commands and Dockerfile if you need customization or newer version of httrack