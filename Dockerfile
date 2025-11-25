# dockerfile
FROM golang:1.21.0 AS builder
WORKDIR /app 
COPY go.mod ./ 
COPY go.sum ./ 
RUN go mod download 
COPY . . 
RUN go mod tidy
RUN CGO_ENABLED=0 go build -o main .
FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/main .
COPY tracker.db /app/tracker.db
CMD ["./main"]
