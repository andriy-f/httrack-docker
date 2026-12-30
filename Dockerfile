FROM debian:trixie-slim

# RUN apt-get update && apt-get install -y \
#     httrack \
#     && rm -rf /var/lib/apt/lists/*

RUN apt-get update && env DEBIAN_FRONTEND=noninteractive apt-get install -y build-essential zlib1g-dev libssl-dev ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY ./httrack-3.52.0.tar.gz /app/

WORKDIR /app

RUN tar -xvf httrack-3.52.0.tar.gz
WORKDIR /app/httrack-3.52.0
RUN ./configure 
RUN make 
RUN make install

# Copy the CA certificate for HTTPS connections
# COPY ca.crt .
# RUN cp ca.crt /usr/local/share/ca-certificates/ && update-ca-certificates

WORKDIR /data

CMD ["httrack", "--help"]