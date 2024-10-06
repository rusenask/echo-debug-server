# Build stage
FROM golang:1.20-alpine AS builder

WORKDIR /app

# Copy go mod and sum files
COPY go.mod ./

# Download dependencies
RUN go mod download

# Copy source code
COPY *.go ./

# Build the application
RUN CGO_ENABLED=0 GOOS=linux go build -o /server

# Final stage
FROM alpine:3.14

WORKDIR /

# Copy the binary from the builder stage
COPY --from=builder /server /server

# Expose the port the server listens on
EXPOSE 8888

# Run the server
CMD ["/server"]
