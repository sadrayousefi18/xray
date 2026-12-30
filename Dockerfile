FROM alpine:3.20
RUN apk add --no-cache curl unzip && curl -fL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && unzip /tmp/x.zip xray -d /usr/local/bin
COPY start.sh /start.sh
CMD ["sh","/start.sh"]
