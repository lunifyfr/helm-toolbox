FROM debian:bookworm

ARG HELM_VERSION=v3.20.2
ARG KUBECTL_VERSION=v1.32.0

RUN set -ex \
    && apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates net-tools ssh \
    && curl -1sLf 'https://artifacts-cli.infisical.com/setup.deb.sh' | bash \
    && apt-get update \
    && apt-get install -y --no-install-recommends sshpass infisical jq \
    && curl -fsSL "https://get.helm.sh/helm-${HELM_VERSION}-linux-amd64.tar.gz" \
        | tar -xz -C /tmp \
    && install -o root -g root -m 0755 /tmp/linux-amd64/helm /usr/local/bin/helm \
    && curl -fsSL -o /tmp/kubectl "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl" \
    && install -o root -g root -m 0755 /tmp/kubectl /usr/local/bin/kubectl \
    && apt-get -y autoremove \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

CMD ["bash"]
