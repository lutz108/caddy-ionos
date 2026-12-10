FROM caddy:2.11.9-builder@sha256:debf8261e1329521375b2b780e854f0fd0f34d47d866df1cd31647f21b139257 AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/ionos \
    --with github.com/mholt/caddy-l4

# The image is tagged with this version, keep it in sync with the builder.
FROM caddy:2.11.9@sha256:05d7be1eb161002c57802c6e55758fb833decec4de0ad085a91306d42c7dba41

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
