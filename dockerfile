FROM golang:1.22 AS builder
WORKDIR /app
COPY . .
RUN go build -o app .

FROM debian:bullseye-slim
COPY --from=builder /app/app /app
EXPOSE 8080
CMD ["/app"]
