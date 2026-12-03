FROM golang:alpine AS build
WORKDIR /src
COPY . .
RUN go build -o app .

FROM alpine
COPY --from=build /src/app /app
EXPOSE 8080
CMD ["/app"]
