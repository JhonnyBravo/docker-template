FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Tokyo

RUN apt-get update && apt-get install -y \
    tzdata \
    locales \
    sudo \
    git \
    vim \
    less \
    shellcheck \
    shfmt \
    bash-completion \
    bats \
    && rm -rf /var/lib/apt/lists/*

# タイムゾーン
RUN ln -sf /usr/share/zoneinfo/Asia/Tokyo /etc/localtime \
    && dpkg-reconfigure -f noninteractive tzdata

# 日本語 locale
RUN locale-gen ja_JP.UTF-8

ENV LANG=ja_JP.UTF-8
ENV LANGUAGE=ja_JP:ja
ENV LC_ALL=ja_JP.UTF-8

# ユーザー
RUN useradd -m -s /bin/bash test_user01 \
 && useradd -m -s /bin/bash test_user02 \
 && usermod -aG sudo test_user01 \
 && echo "test_user01 ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers \
 && groupadd test_group \
 && usermod -aG test_group test_user01 \
 && usermod -aG test_group test_user02

# workspace
RUN mkdir /workspace && chown test_user01:test_user01 /workspace

WORKDIR /workspace
USER test_user01

CMD ["/bin/bash"]
