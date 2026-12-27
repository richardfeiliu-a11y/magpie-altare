# Wrapper image: official magpie + cloudflared in one container for Altare Docker Apps.
FROM ghcr.io/yetone/magpie:latest

# Altare keeps the app's "Data folder" (/data) across redeploys; the stock image
# keeps everything under /config. Point HOME and the XDG dirs at /data instead.
ENV HOME=/data/home \
    XDG_CONFIG_HOME=/data \
    XDG_CACHE_HOME=/data/cache \
    XDG_DATA_HOME=/data/data \
    XDG_STATE_HOME=/data/state

USER root
COPY --from=cloudflare/cloudflared:latest /usr/local/bin/cloudflared /usr/local/bin/cloudflared
COPY entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh

USER nonroot
EXPOSE 3430
ENTRYPOINT ["/entrypoint.sh"]
