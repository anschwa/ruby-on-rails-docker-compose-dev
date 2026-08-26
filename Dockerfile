FROM ubuntu:26.04

# Packages
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    ca-certificates \
    curl \
    git \
    gpg \
    libffi-dev \
    libgmp-dev \
    libjemalloc2 \
    libncurses-dev \
    libpq-dev \
    libvips \
    libyaml-dev \
    pkg-config \
    postgresql-client \
    sqlite3 \
    tzdata \
    zlib1g-dev \
    && \
    ln -s /usr/lib/$(uname -m)-linux-gnu/libjemalloc.so.2 /usr/local/lib/libjemalloc.so && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

# Ruby
RUN cd /opt && \
    curl -L https://github.com/postmodern/ruby-install/releases/download/v0.10.2/ruby-install-0.10.2.tar.gz -O && \
    tar -xzvf ruby-install-0.10.2.tar.gz && \
    cd ruby-install-0.10.2 && \
    make install && \
    ruby-install ruby && \
    cd /opt && \
    curl -L https://github.com/postmodern/chruby/releases/download/v0.3.9/chruby-0.3.9.tar.gz -O && \
    tar -xzvf chruby-0.3.9.tar.gz && \
    cd chruby-0.3.9 && \
    make install

# Node
ENV NVM_DIR=/root/.nvm
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.7/install.sh | bash && \
    . /root/.nvm/nvm.sh && \
    nvm install --lts && \
    nvm use --lts

# Configuration
RUN echo 'alias ls="ls --color -lahp"' >> /root/.bashrc && \
    echo 'alias g="grep -F"' >> /root/bashrc && \
    echo '. /usr/local/share/chruby/chruby.sh' >> /root/.bashrc && \
    echo 'chruby 4.0.6' >> /root/.bashrc && \
    echo

# Start with shell
ENTRYPOINT []
