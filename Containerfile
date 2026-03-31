FROM quay.io/modh/odh-pytorch-notebook:v3-20250808

USER root

RUN dnf install -y \
  cuda-compiler-12-8 \
  cuda-libraries-12-8 \
  cuda-libraries-devel-12-8 \
  ca-certificates \
  cmake \
  dos2unix \
  bc && \
  dnf clean all

RUN python -m pip install --upgrade pip setuptools wheel && \
    pip uninstall -y torch torchvision torchaudio || true && \
    pip install --no-cache-dir --upgrade --force-reinstall \
      torch==2.11.0 \
      torchvision \
      torchaudio \
      --index-url https://download.pytorch.org/whl/cu128 && \
    pip install --no-cache-dir bash_kernel && \
    python -m bash_kernel.install


RUN chown -R 1001:0 /opt/app-root/src && \
    chmod -R g=u /opt/app-root/src

USER 1001