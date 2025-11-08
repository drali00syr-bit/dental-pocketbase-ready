FROM alpine:latest

RUN apk add --no-cache wget unzip

# حمل PocketBase
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.22.9/pocketbase_0.22.9_linux_amd64.zip -O /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /app/

WORKDIR /app
EXPOSE 8080

CMD ["./pocketbase", "serve", "--http=0.0.0.0:8080"]
