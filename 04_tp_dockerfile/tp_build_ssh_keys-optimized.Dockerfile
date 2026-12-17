FROM debian:testing

# Variables
ARG user
ARG keypub_file=./tp_build_ed25519.pub

# Installation serveur SSH et création utilisateur
RUN apt update && \
    apt install -y openssh-server && \
    useradd -m -s /bin/bash ${user}

# configuration authentification avec clé SSH
ADD --chown=${user} ssh_client_config_dir.tar.gz /home/${user}

EXPOSE 22

CMD [ "/usr/sbin/sshd", "-D" ]