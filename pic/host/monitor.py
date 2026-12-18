#!/usr/bin/env python3
"""Monitor / prueba mínima del protocolo USB CDC de la Dobladora.

Uso:
    pip install pyserial
    python monitor.py COM5              # muestra tramas recibidas (heartbeat)
    python monitor.py COM5 --ping       # manda CMD_PING y espera ACK + DONE
"""
import argparse
import struct
import sys
import time

try:
    import serial
except ImportError:
    print("Falta pyserial:  pip install pyserial", file=sys.stderr)
    raise SystemExit(2)

SYNC1, SYNC2 = 0xAA, 0x55
VERSION = 0x01
NODE_PIC, NODE_HMI = 0x01, 0x02
TYPE_HEARTBEAT = 0x01
TYPE_CMD = 0x10
TYPE_ACK = 0x11
TYPE_DONE = 0x12
TYPE_ERROR = 0x13
TYPE_POS = 0x20
TYPE_EMERGENCY = 0x80
FLAG_ACK_REQ = 0x01
CMD_PING = 0x00

NAMES = {
    TYPE_HEARTBEAT: "HEARTBEAT",
    TYPE_CMD: "CMD",
    TYPE_ACK: "ACK",
    TYPE_DONE: "DONE",
    TYPE_ERROR: "ERROR",
    TYPE_POS: "POS",
    TYPE_EMERGENCY: "EMERGENCIA",
}


def crc16_ccitt(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1021) & 0xFFFF if crc & 0x8000 else (crc << 1) & 0xFFFF
    return crc


def build_frame(node: int, typ: int, flags: int, seq: int, payload: bytes) -> bytes:
    body = bytes([VERSION, node, typ, flags, seq & 0xFF, len(payload)]) + payload
    crc = crc16_ccitt(body)
    return bytes([SYNC1, SYNC2]) + body + struct.pack("<H", crc)


def describe(frame: dict) -> str:
    name = NAMES.get(frame["type"], "TIPO_0x%02X" % frame["type"])
    return "node=%d %s seq=%d flags=0x%02X len=%d data=%s" % (
        frame["node"], name, frame["seq"], frame["flags"], frame["len"],
        frame["data"].hex(" "),
    )


def extract_frames(buffer: bytes):
    frames = []
    i = 0
    while True:
        pos = buffer.find(bytes([SYNC1, SYNC2]), i)
        if pos < 0:
            return frames, buffer[-1:] if buffer.endswith(bytes([SYNC1])) else b""
        if len(buffer) < pos + 8:
            return frames, buffer[pos:]
        hdr = buffer[pos + 2:pos + 8]
        version, node, typ, flags, seq, length = hdr
        if version != VERSION or length > 32:
            i = pos + 1
            continue
        total = 2 + 6 + length + 2
        if len(buffer) < pos + total:
            return frames, buffer[pos:]
        body = buffer[pos + 2:pos + 8 + length]
        got_crc = struct.unpack("<H", buffer[pos + 8 + length:pos + total])[0]
        if crc16_ccitt(body) != got_crc:
            i = pos + 1
            continue
        frames.append(dict(version=version, node=node, type=typ, flags=flags,
                           seq=seq, len=length, data=buffer[pos + 8:pos + 8 + length]))
        i = pos + total


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("port")
    ap.add_argument("--ping", action="store_true", help="enviar CMD_PING y esperar DONE")
    ap.add_argument("--seconds", type=float, default=8.0)
    args = ap.parse_args()

    ser = serial.Serial(args.port, 115200, timeout=0.05)
    try:
        if args.ping:
            seq = 1
            frame = build_frame(NODE_HMI, TYPE_CMD, FLAG_ACK_REQ, seq, bytes([CMD_PING]))
            print("TX", frame.hex(" "))
            ser.write(frame)
            ser.flush()
            deadline = time.time() + args.seconds
            got_done = False
            buf = b""
            while time.time() < deadline:
                buf += ser.read(256)
                frames, buf = extract_frames(buf)
                for f in frames:
                    print(time.strftime("%H:%M:%S"), "RX", describe(f))
                    if f["type"] in (TYPE_ACK, TYPE_DONE) and f["seq"] == seq:
                        if f["type"] == TYPE_DONE:
                            got_done = True
            return 0 if got_done else 1
        else:
            deadline = time.time() + args.seconds
            buf = b""
            while time.time() < deadline:
                buf += ser.read(256)
                frames, buf = extract_frames(buf)
                for f in frames:
                    print(time.strftime("%H:%M:%S"), "RX", describe(f))
            return 0
    finally:
        ser.close()


if __name__ == "__main__":
    raise SystemExit(main())
