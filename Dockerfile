FROM debian:12.9

RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y which sed binutils build-essential diffutils gcc g++ \
    bash patch gzip bzip2 perl tar cpio unzip rsync file bc findutils wget  \
    python3 libncurses5-dev libncursesw5-dev libncurses5 libncursesw5 git   \
    chrpath debianutils diffstat gawk iputils-ping libacl1 liblz4-tool     \
    locales python3-git python3-jinja2 python3-pexpect python3-pip        \
    python3-subunit socat texinfo xz-utils zstd bmap-tools                \
    curl cvs mercurial openssh-client subversion && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && \
    locale-gen

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

WORKDIR /home/devops/yocto-pi5

RUN git clone https://git.yoctoproject.org/poky -b scarthgap
RUN git clone https://git.yoctoproject.org/meta-raspberrypi -b scarthgap
RUN git clone https://git.openembedded.org/meta-openembedded -b scarthgap

RUN useradd -m -s /bin/bash devops && \
    usermod -aG root devops && \
    chown -R devops:devops /home/devops

USER devops

WORKDIR /home/devops 

CMD ["/bin/bash"]
