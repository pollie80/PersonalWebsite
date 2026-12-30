# The Blood build for Windows needs Visual Studio, so this builds the site in Linux instead.
FROM debian:trixie-slim
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends clang lld ca-certificates curl git >/dev/null
RUN curl -fsSLo /tmp/blood.tar.gz "https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-linux-x86_64.tar.gz" \
    && echo "6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b  /tmp/blood.tar.gz" | sha256sum -c - \
    && mkdir /opt/blood && tar xzf /tmp/blood.tar.gz -C /opt/blood && rm /tmp/blood.tar.gz
ENV PATH=/opt/blood:$PATH
WORKDIR /site/blood-src
CMD ["sh", "build.sh"]
