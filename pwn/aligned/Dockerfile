FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends socat && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -m ctf

COPY dist/aligned /home/ctf/aligned
COPY flag.txt /flag.txt

RUN chmod 755 /home/ctf/aligned && \
    chown root:ctf /flag.txt && \
    chmod 440 /flag.txt

USER ctf
WORKDIR /home/ctf

EXPOSE 3003

CMD ["socat", "TCP-LISTEN:3003,reuseaddr,fork", "EXEC:/home/ctf/aligned,stderr"]