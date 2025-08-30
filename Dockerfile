# build
# =====================================

FROM golang:1.24.4-alpine AS build

WORKDIR /tmp/src

RUN mkdir -p /tmp/src

COPY . .

RUN go mod download && \
    go mod verify && \
    go build -v -o /tmp/src/ss .


# main
# =====================================

FROM scratch
EXPOSE 8080

COPY --from=build /tmp/src/ss /
CMD ["/ss", "-port", "8080", "-host", "0.0.0.0", "/docs"]
