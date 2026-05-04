FROM quay.io/modh/odh-pytorch-notebook:v3-20250808

USER root

RUN dnf install -y \
  cuda-compiler-12-1 \
  cuda-libraries-12-1 \
  cuda-libraries-devel-12-1 \
  ca-certificates \
  cmake \
  dos2unix \
  bc \
  gcc \
  make \
  ncurses-devel \
  wget && \
  dnf clean all

RUN cd /tmp && \
  wget https://ftp.gnu.org/gnu/screen/screen-4.9.1.tar.gz && \
  tar xzf screen-4.9.1.tar.gz && \
  cd screen-4.9.1 && \
  ./configure --prefix=/usr/local && \
  make && \
  make install && \
  cd / && \
  rm -rf /tmp/screen-4.9.1*

RUN python -m pip install --upgrade pip setuptools wheel && \
    pip uninstall -y torch torchvision torchaudio || true && \
    pip install --no-cache-dir --upgrade --force-reinstall \
      torch==2.4.1 \
      torchvision \
      torchaudio \
      --index-url https://download.pytorch.org/whl/cu121 && \
    pip install --no-cache-dir bash_kernel && \
    python -m bash_kernel.install

RUN pip install --no-cache-dir https://github.com/Lightning-AI/lightning/archive/refs/heads/master.zip -U

RUN chown -R 1001:0 /opt/app-root/src && \
    chmod -R g=u /opt/app-root/src

USER 1001