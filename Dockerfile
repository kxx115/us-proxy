FROM alpine:3.20
RUN apk add --no-cache curl gcompat && \
    curl -L -o /tmp/sing-box.tar.gz https://github.com/SagerNet/sing-box/releases/download/v1.14.8/sing-box-1.14.8-linux-amd64.tar.gz && \
    tar -xzf /tmp/sing-box.tar.gz -C /tmp && \
    mv /tmp/sing-box-1.14.8-linux-amd64/sing-box /usr/local/bin/sing-box && \
    cp /tmp/sing-box-1.14.8-linux-amd64/libcronet.so /usr/local/bin/ && \
    chmod +x /usr/local/bin/sing-box && \
    rm -rf /tmp/sing-box.tar.gz /tmp/sing-box-1.14.8-linux-amd64
COPY config.template.json /app/config.template.json
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh
CMD ["/app/start.sh"]
