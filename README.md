# jupyter-pytorch-v2.11

A Jupyter OpenShift AI Image with PyTorch and CUDA for GPUs. Based on the Red Hat Data Services notebook images on GitHub for Jupyter Lab Notebook integration with an upgraded pytorch and cuda.

Base image: quay.io/modh/odh-pytorch-notebook:v3-20250808

| System packages | Description |
| --- | --- |
| cuda-toolkit | CUDA Toolkit meta-package. |

## Version information
- Python 3.11.11<br>
- Pytorch 2.11.0 <br>
- cuda-toolkit 12.8.1 <br>

## Instructions on building the container

First clone this repo:
```bash
git clone https://github.com/nerc-images/cuda-jupyter-pytorch.git
```
Once you cd into the `cuda-jupyter-pytorch` directory, to build the image run:
```bash
make build
```
To push the image to the quay.io repo: `nerc-images/jupyter-pytorchv2.11-cuda`, run:
```bash
make push
```
To run the image locally, run:
```bash
make run
```

And then from the logs of the image, click/paste one of the links into the browser that begin with token:
```logs
http://localhost:8888/lab?token=abcd...
```