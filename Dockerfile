FROM ubuntu:latest

WORKDIR /ide
RUN apt-get update && apt-get install -y \
x11-apps \
xauth \
openjdk-17-jdk \
&& rm -rf /var/lib/apt/lists/*


WORKDIR /ide/apps
COPY ./calc.jar .


WORKDIR /ide
ENV DISPLAY=host.docker.internal:0

CMD xeyes & \
xclock & \
java -jar ./apps/calc.jar