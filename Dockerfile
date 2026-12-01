FROM ghcr.io/xtls/xray-core:26.11.9 AS xray
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata
COPY --from=xray /usr/local/bin/xray /usr/local/bin/xray
COPY --from=xray /usr/local/share/xray /usr/local/share/xray
COPY config.json.template /usr/local/etc/xray/config.json.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh /usr/local/bin/xray
ENV XRAY_LOCATION_ASSET=/usr/local/share/xray
EXPOSE 3000
ENTRYPOINT ["/entrypoint.sh"]
