FROM nvidia/cuda:12.2.2-devel-ubuntu20.04

RUN rm -f /etc/apt/sources.list.d/cuda.list

RUN apt-get update \
    && apt-get -y install --no-install-recommends wget ca-certificates \
    && mkdir -p /peakminer \
    && wget -O /peakminer/peakminer https://github.com/peakminer/peakminer/releases/download/v1.0.6/peakminer-1.0.6-linux-x86_64 \
    && chmod +x /peakminer/peakminer \
    && ln -sf libcuda.so.1 /lib/x86_64-linux-gnu/libcuda.so \
    && ln -sf libnvidia-ml.so.1 /lib/x86_64-linux-gnu/libnvidia-ml.so \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /peakminer

ENTRYPOINT ["./peakminer"]
