# The go-service build contract of stakater/actions (docs/pipelines.md there).
PLATFORMS ?= linux/amd64
IMAGE_DIR ?= _out
KIND_CLUSTER ?= fixture

.PHONY: verify lint test docker-build helm-lint helm-test test-e2e

verify:
	test -z "$$(gofmt -l .)"
	go mod tidy -diff

lint:
	go vet ./...

test:
	go test ./...

docker-build:
	mkdir -p $(IMAGE_DIR)
	docker buildx build --platform $(PLATFORMS) --output type=oci,dest=$(IMAGE_DIR)/distroless.tar .
	docker buildx build --platform $(PLATFORMS) --build-arg BASE=scratch --output type=oci,dest=$(IMAGE_DIR)/scratch.tar .

helm-lint:
	helm lint chart

helm-test:
	helm unittest chart

test-e2e:
	kind create cluster --name $(KIND_CLUSTER) --wait 120s
	docker build -t fixture:e2e .
	kind load docker-image fixture:e2e --name $(KIND_CLUSTER)
	helm install fixture chart --set image.repository=fixture --set image.tag=e2e --wait --timeout 3m
	kubectl rollout status deployment/fixture --timeout 120s
	kind delete cluster --name $(KIND_CLUSTER)
