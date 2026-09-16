FROM ubuntu:22.04 AS builder

RUN apt-get update && \
    apt-get install -y --no-install-recommends gcc libc6-dev && \
    rm -rf /var/lib/apt/lists/*

COPY src/feed-me-the-stack.c /build/feed-me-the-stack.c

RUN gcc -o /build/feed-me-the-stack /build/feed-me-the-stack.c \
        -fno-stack-protector \
        -no-pie \
        -O0 \
        -U_FORTIFY_SOURCE \
        -D_FORTIFY_SOURCE=0

FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends socat && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -m ctf

COPY --from=builder /build/feed-me-the-stack /home/ctf/feed-me-the-stack
COPY flag.txt /flag.txt

RUN chmod 755 /home/ctf/feed-me-the-stack && \
    chown root:ctf /flag.txt && \
    chmod 440 /flag.txt

USER ctf
WORKDIR /home/ctf

EXPOSE 3003

CMD ["socat", "TCP-LISTEN:3003,reuseaddr,fork", "EXEC:/home/ctf/feed-me-the-stack,stderr"]