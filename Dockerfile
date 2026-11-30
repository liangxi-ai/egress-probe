FROM alpine:3.20
RUN apk add --no-cache curl >/dev/null 2>&1 || true
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 8080
CMD ["/start.sh"]
