#!/bin/sh
echo "=== EGRESS PROBE ==="
echo "date: $(date -u 2>/dev/null)"
echo "country: $(curl -s --max-time 10 https://ipinfo.io/country 2>&1)"
echo "cf-trace: $(curl -s --max-time 10 https://cloudflare.com/cdn-cgi/trace 2>&1 | grep -E '^(loc|ip)=' | tr '\n' ' ')"
echo "1111: $(curl -s -o /dev/null -w '%{http_code}' --max-time 10 https://1.1.1.1 2>&1)"
echo "github: $(curl -s -o /dev/null -w '%{http_code}' --max-time 10 https://api.github.com 2>&1)"
echo "=== END PROBE ==="
# 起个最小 HTTP 服务，让平台的健康检查不判死
while true; do
  { printf 'HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok'; } | nc -l -p 8080 -q 1 2>/dev/null || sleep 2
done
