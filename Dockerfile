FROM golang:1.25-alpine AS builder

WORKDIR /src

COPY go.mod ./
COPY cmd/ ./cmd/

RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /out/server ./cmd/server

FROM alpine:3.20

RUN adduser -D -H -u 65532 appuser

COPY --from=builder /out/server /usr/local/bin/server

USER 65532:65532

EXPOSE 8080

ENTRYPOINT ["/usr/local/bin/server"]
