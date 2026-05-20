FROM apache/nifi:latest

USER root

RUN apt update && apt install -y csvkit

USER nifi