ARG BASE=gcr.io/distroless/static:nonroot
FROM --platform=$BUILDPLATFORM golang:1.26 AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY go.mod main.go ./
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o /fixture .

FROM ${BASE}
COPY --from=build /fixture /fixture
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["/fixture"]
