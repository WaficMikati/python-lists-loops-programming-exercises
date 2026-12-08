FROM gitpod/workspace-full:latest

SHELL ["/bin/bash", "-c"]

RUN sudo apt-get update \
    && sudo apt-get update \
    && sudo apt-get clean \
    && sudo rm -rf /var/cache/apt/* /var/lib/apt/lists/* /tmp/*

# uv installs the Python version pinned in .python-version and the grading tools
# from pyproject.toml; .gitpod.yml runs `uv sync` once the repo is cloned
USER gitpod
WORKDIR /home/gitpod/
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/workspace/.venv/bin:/home/gitpod/.local/bin:$PATH"
ENV UV_PROJECT_ENVIRONMENT=/workspace/.venv
RUN uv python install 3.14

RUN echo "" >> $HOME/.bashrc
RUN echo "unset DATABASE_URL" >> $HOME/.bashrc
RUN echo "export DATABASE_URL" >> $HOME/.bashrc

RUN npm i @learnpack/learnpack@2.1.56 -g && learnpack plugins:install @learnpack/python@1.0.3
