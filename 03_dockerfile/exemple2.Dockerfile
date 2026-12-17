FROM debian:13

COPY data.txt /

RUN  apt update

RUN  apt install -y redis-server

EXPOSE 6379/tcp
EXPOSE 80

RUN useradd -m -s /bin/bash camille

RUN groupadd utilisateurs

USER camille:utilisateurs

WORKDIR /home/camille/

RUN mkdir exemple/