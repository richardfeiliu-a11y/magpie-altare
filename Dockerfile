# Wrapper image: official magpie + cloudflared in one container for Altare Docker Apps.
FROM ghcr.io/yetone/magpie:latest

USER root
COPY --from=cloudflare/cloudflared:latest /usr/local/bin/cloudflared /usr/local/bin/cloudflared
COPY entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh

USER nonroot
EXPOSE 3430
ENTRYPOINT ["/entrypoint.sh"]
