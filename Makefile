USER = nerc-images
IMAGE_NAME = jupyter-pytorchv2.11-cuda
TAG = latest
REGISTRY = quay.io/$(USER)
LOCAL_IMAGE = localhost/$(IMAGE_NAME):$(TAG)
FULL_IMAGE = $(REGISTRY)/$(IMAGE_NAME):$(TAG)

build:
	podman build -t $(IMAGE_NAME):$(TAG) -f Containerfile .

run:
	podman run -it -p 8888:8888 $(LOCAL_IMAGE)

push:
	podman tag $(LOCAL_IMAGE) $(FULL_IMAGE)
	podman push $(FULL_IMAGE)

login:
	podman login quay.io

clean:
	podman rmi $(LOCAL_IMAGE)