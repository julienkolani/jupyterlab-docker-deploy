# Use Ubuntu as the base image
FROM ubuntu:latest

# Set environment variables
ENV DEBIAN_FRONTEND noninteractive

# Create the 'julien' user with root privileges
RUN useradd -m -s /bin/bash julien && \
    echo "julien:julien91494611" | chpasswd && \
    usermod -aG root julien

WORKDIR /home/app/

# Install necessary packages
RUN --mount=target=/var/lib/apt/lists,type=cache,sharing=locked \
	--mount=target=/var/cache/apt,type=cache,sharing=locked \
    apt-get update -y && \
    apt-get -o APT::Install-Recommends=false upgrade -y && \
    apt-get install -y python3 python3-pip python3-venv && \
    apt-get autoremove -y

RUN python3 -m venv ./venv

ENV PATH="/home/app/venv/bin:$PATH"

RUN --mount=type=cache,target=~/.cache \
    --mount=type=bind,source=requirements.txt,target=requirements.txt \
    ./venv/bin/pip install --upgrade pip && \
    ./venv/bin/pip install -r requirements.txt && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN jupyter lab --generate-config

# Set the password for JupyterLab
RUN echo "c.ServerApp.password = ''" > /home/julien/.jupyter/jupyter_lab_config.py

RUN echo "c.ServerApp.token = ''" > /home/julien/.jupyter/jupyter_lab_config.py

RUN echo "c.ServerApp.iopub_data_rate_limit = 100000000.0" > /home/julien/.jupyter/jupyter_lab_config.py

COPY requirements.txt .

# Expose port 8000 for Jupyter Lab
EXPOSE 8000

# Entrypoint to keep JupyterLab in the foreground
ENTRYPOINT ["jupyter", "lab", "--ip=0.0.0.0", "--port=8000", "--no-browser", "--notebook-dir=/home/julien"]