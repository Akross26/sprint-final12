FROM golang:1.25-alpine AS builder

WORKDIR /app

COPY go.mod go.sum* ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o parcel-tracker .

FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/parcel-tracker .
COPY --from=builder /app/tracker.db .

CMD ["./parcel-tracker"]

