FROM node:22-slim

WORKDIR /app

# 仓库根目录里的源码包，构建时自动解包
COPY weiliao-src.tar.gz ./
RUN tar -xzf weiliao-src.tar.gz && rm weiliao-src.tar.gz

EXPOSE 8080

CMD ["node", "server.js"]
