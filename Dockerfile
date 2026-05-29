FROM ubuntu:noble

COPY meta-start.sh /usr/local/bin/
COPY SSI-RootCA.crt certadmin.crt /usr/local/share/ca-certificates/

RUN /bin/bash -c '\
    (userdel -r ubuntu 2>/dev/null || true) && \
    apt-get update -q -y && apt-get upgrade -q -y && \
    apt-get install -y --no-install-recommends build-essential ca-certificates curl git gnupg libjemalloc-dev liblz4-dev libsnappy-dev libzstd-dev libudev-dev net-tools ssh sudo vim && \
    update-ca-certificates && \
    curl -sL -o /tmp/go.tar.gz https://dl.google.com/go/go1.22.12.linux-amd64.tar.gz && \
    pushd /usr/local/ && \
    tar xfz /tmp/go.tar.gz && \
    cd /usr/local/bin/ && \
    ln -sf ../go/bin/* . && \
    popd && \
    rm /tmp/go.tar.gz && \
    curl -sL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs && \
    apt-get install -y python3 python3-pip && \
    chmod a+x /usr/local/bin/meta-start.sh && \
    chmod a=rwx /home && chmod o+t /home && \
    sed -i -e "s/^UsePAM yes/UsePAM no/" /etc/ssh/sshd_config && \
    /usr/local/bin/meta-start.sh setup-skel'

ENTRYPOINT ["/usr/local/bin/meta-start.sh"]
