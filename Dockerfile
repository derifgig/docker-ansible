FROM python:3.14-slim

RUN apt update && apt install -y \
    git \
    openssh-client \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir ansible

CMD ["/bin/bash"]
