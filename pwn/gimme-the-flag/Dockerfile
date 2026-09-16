FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends socat && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -m ctf

COPY dist/gimme-the-flag /home/ctf/gimme-the-flag
COPY flag.txt /flag.txt

RUN chmod 755 /home/ctf/gimme-the-flag && \
    chown root:ctf /flag.txt && \
    chmod 440 /flag.txt

USER ctf
WORKDIR /home/ctf

EXPOSE 3003

CMD ["socat", "TCP-LISTEN:3003,reuseaddr,fork", "EXEC:/home/ctf/gimme-the-flag,stderr"]