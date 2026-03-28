FROM ubuntu:24.04

RUN apt update && apt install -y openssh-server sudo

RUN mkdir /var/run/sshd

RUN echo 'root:MR' | chpasswd

RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd","-D"]
