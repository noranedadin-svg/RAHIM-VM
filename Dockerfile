FROM teddysun/v2ray:latest

# التأكد من مزامنة الوقت داخل الحاوية
RUN ln -sf /usr/share/zoneinfo/Asia/Riyadh /etc/localtime

COPY config.json /etc/v2ray/config.json

EXPOSE 8080

CMD ["v2ray", "run", "-config", "/etc/v2ray/config.json"]
