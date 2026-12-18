
FROM caddy:builder AS builder

# Build Caddy with DNS modules
RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/caddy-dns/linode \
    --with github.com/caddy-dns/namecheap \
    --with github.com/caddy-dns/godaddy \
    --with github.com/caddy-dns/duckdns \
    --with github.com/caddy-dns/vultr \
    --with github.com/caddy-dns/hetzner/v2 \
    --with github.com/caddy-dns/ovh

FROM caddy:latest

# Add metadata labels
LABEL org.opencontainers.image.title="Caddy with DNS modules" \
      org.opencontainers.image.description="Caddy web server with multiple DNS provider modules for automatic TLS" \
      org.opencontainers.image.source="https://github.com/danielmcdonough/caddy-fat-dns" \
      org.opencontainers.image.vendor="danielmcdonough"

# Copy the custom-built Caddy binary
COPY --from=builder /usr/bin/caddy /usr/bin/caddy

# Verify the build includes our modules
RUN caddy list-modules | grep dns
