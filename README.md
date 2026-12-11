# Sigil Engine

**Adwa CTF · Reverse Engineering · Insane · Port 8091**

Nightfall's license-sync daemon still checks activations with `sigil-engine`,
a verifier ORACLE-7 rebuilt during the October maintenance window. The source
was "temporarily" omitted. The binary is stripped, static, and refuses to
explain itself.

Recover the 24-character sigil the verifier expects, then submit it to the live
service.

## Service

```text
GET  /download     stripped static x86-64 ELF
GET  /health       build/service JSON
POST /submit       answer=<sigil> -> flag on success
```

Example:

```bash
curl -O http://<host>:8091/download
curl -X POST http://<host>:8091/submit --data-urlencode 'answer=<sigil>'
```

The platform injects the real per-player flag at runtime; no flag is baked into
the artifact or the image.

## Run locally

```bash
docker compose up -d --build
curl -s http://127.0.0.1:8091/health
```

The local compose injects `AdwaCTF{local_test_flag_sigil_engine}` for testing.
The real event flag is injected by the platform.

## Hints

1. The `SGVM` header is cleartext: magic, 4-byte length, 4-byte seed. The
   bytecode that follows is not.
2. The checker is a custom virtual machine, not a native x86 routine. Recover
   the instruction format and emulate it.
3. A tracer changes the keystream, so a debugger fails closed. Static
   unpacking is the intended path.

## Flag

Submit the printed `AdwaCTF{...}` value. The flag is dynamic per player.
