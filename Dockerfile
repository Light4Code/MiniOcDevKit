FROM node:26.2.0-trixie-slim

ARG USERNAME=dev

# ---- system dependencies ----
RUN apt-get update && apt-get install -y \
    bash \
    curl \
    git \
    sudo \
    ca-certificates \
    openssl \
    tzdata \
    libstdc++6 \
    libgcc-s1 \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g \
    open-websearch

# ---- create user (clean + consistent home) ----
RUN useradd -m -s /bin/bash ${USERNAME} && \
    echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# ---- ensure correct ownership of home ----
RUN mkdir -p /home/${USERNAME} && \
    chown -R ${USERNAME}:${USERNAME} /home/${USERNAME}

# ---- runtime environment (CRITICAL for Bun/OpenCode) ----
ENV HOME=/home/${USERNAME}
ENV USER=${USERNAME}

ENV XDG_CONFIG_HOME=/home/${USERNAME}/.config
ENV XDG_CACHE_HOME=/home/${USERNAME}/.cache
ENV XDG_STATE_HOME=/home/${USERNAME}/.local/state

ENV PATH="/home/${USERNAME}/.opencode/bin:${PATH}"
ENV TMPDIR=/tmp
ENV TERM=xterm-256color

# ---- switch to user ----
USER ${USERNAME}
WORKDIR /home/${USERNAME}

# ---- pre-create XDG dirs (prevents Bun EACCES) ----
RUN mkdir -p \
    $HOME/.config \
    $HOME/.cache \
    $HOME/.local/state

# ---- install opencode ----
RUN curl -fsSL https://opencode.ai/install | bash

# ---- verify install ----
RUN /home/${USERNAME}/.opencode/bin/opencode --version

CMD ["bash"]