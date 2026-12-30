cat > /tmp/c.json <<J
{"inbounds":[{"port":${PORT:-10000},"protocol":"vless",
"settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},
"streamSettings":{"network":"ws","wsSettings":{"path":"/ws"}}}],
"outbounds":[{"protocol":"freedom"}]}
J
exec xray run -c /tmp/c.json
