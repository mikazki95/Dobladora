# Protocolo Dobladora v1 (USB CDC)

Protocolo propio inspirado en la arquitectura de CANopen (nodos, heartbeat,
mensajes con o sin respuesta, secuencia). **No es CANopen** y no es compatible
con herramientas CANopen. Viaja por el USB CDC de aplicaciones del PIC18F4550;
también se puede usar sobre UART sin cambiar las tramas.

## Trama

```text
[AA 55] [VER] [NODO] [TIPO] [FLAGS] [SEQ] [LEN] [DATOS...] [CRC16]
```

| Campo | Tamaño | Descripción |
|---|---:|---|
| `AA 55` | 2 | Sincronía |
| `VER` | 1 | Versión; actualmente `0x01` |
| `NODO` | 1 | Nodo que **emite** la trama: PIC=`0x01`, HMI=`0x02`, broadcast=`0x00` |
| `TIPO` | 1 | Tipo de mensaje (tabla abajo) |
| `FLAGS` | 1 | bit 0 = `ACK_REQUERIDO` (`0x01`); los demás bits reservados en 0 |
| `SEQ` | 1 | Secuencia; las respuestas repiten el `SEQ` de la orden |
| `LEN` | 1 | Cantidad de bytes de DATOS (0–32) |
| `DATOS` | `LEN` | Carga útil |
| `CRC16` | 2 | CRC-16/CCITT-FALSE, little-endian |

El CRC se calcula sobre los bytes desde `VER` hasta el último byte de `DATOS`
(incluidos ambos). El par de sincronía no entra en el CRC.

CRC-16/CCITT-FALSE: polinomio `0x1021`, inicial `0xFFFF`, sin XOR final.
Vector de prueba: CRC de `"123456789"` = `0x29B1`.

## Tipos de mensaje

| TIPO | Nombre | Dirección | ACK | Estado en el firmware actual |
|---:|---|---|---|---|
| `0x01` | HEARTBEAT | PIC → HMI | No | Implementado |
| `0x10` | CMD | HMI → PIC | Según `FLAGS` | Implementado (solo PING) |
| `0x11` | ACK | PIC → HMI | No | Implementado |
| `0x12` | DONE | PIC → HMI | No | Implementado |
| `0x13` | ERROR | PIC → HMI | No | Implementado |
| `0x20` | POS | PIC → HMI | No | Reservado, pendiente |
| `0x80` | EMERGENCIA | PIC → HMI | No | Reservado, pendiente |

### HEARTBEAT

- El PIC lo manda inmediatamente después de enumerar el USB y después cada
  3000 ms.
- `NODO=0x01`, `TIPO=0x01`, `FLAGS=0x00`, `LEN=1`, `DATOS[0]=0x01`
  (estado OPERACIONAL).
- El `SEQ` del heartbeat es independiente de los demás mensajes.
- La HMI debe marcar `WD_COM` si pasan más de 5000 ms sin heartbeat.

Ejemplo (primer heartbeat, SEQ=0):

```text
AA 55 01 01 01 00 00 01 01 4E 85
```

### CMD PING (prueba implementada)

La HMI manda una orden con `ACK_REQUERIDO`; el PIC responde ACK y luego DONE o
ERROR. El `SEQ` de las respuestas es el mismo de la orden.

```text
HMI → PIC: NODO=02 TIPO=10 FLAGS=01 SEQ=01 LEN=01 DATOS=00   (CMD_PING)
PIC → HMI: NODO=01 TIPO=11 FLAGS=00 SEQ=01 LEN=00            (ACK)
PIC → HMI: NODO=01 TIPO=12 FLAGS=00 SEQ=01 LEN=01 DATOS=00   (DONE)
```

Bytes exactos:

```text
CMD_PING  AA 55 01 02 10 01 01 01 00 00 B4
ACK       AA 55 01 01 11 00 01 00 C3 BF
DONE      AA 55 01 01 12 00 01 01 00 D7 48
```

Un ACK significa "recibí la orden"; no significa que ya terminó. En PING el
DONE confirma la prueba. Comandos desconocidos generan:

```text
ERROR: TIPO=13, DATOS=[op, codigo]
  codigo 0x01 = comando desconocido
  codigo 0x02 = longitud inválida
```

En la versión actual, si `ACK_REQUERIDO=0`, el PIC no contesta al CMD.
Para pruebas se usa siempre `FLAGS=0x01`.

## Prueba rápida en la PC

Con el USB de **aplicaciones** de la Miuvva conectado a la PC debe aparecer un
puerto COM nuevo (CDC):

```bash
pip install pyserial
python host/monitor.py COM5
python host/monitor.py COM5 --ping
```

`--ping` debe mostrar `RX node=1 ACK seq=1` y `RX node=1 DONE seq=1 ...`.
El monitor sin `--ping` muestra los heartbeats y demás tramas recibidas.

## Pendiente / siguientes pasos

- Firmar la trama `POS` con ángulo, home y estado del eje (máx. cada 250 ms).
- Implementar las órdenes de pinza y eje con ACK inmediato y DONE tardío.
- Implementar `EMERGENCIA` y el objeto de alarmas.
- Diccionario de objetos estilo CANopen (índice/subíndice) para parámetros.
- En la HMI: reemplazar `SimMachine` por un backend USB-serie que use estas
  tramas.

## Tiempos en variables

| Variable | Valor actual / propuesto |
|---|---:|
| `HEARTBEAT_PERIOD_MS` | 3000 ms (implementado en `firmware.X/main.c`) |
| `WD_COM_MS` | 5000 ms (watchdog de la HMI; pendiente de integrar) |
| `POS_MS` | 250 ms (propuesto; pendiente) |
| `ACK_MS` | 300 ms (propuesto) |
| `PINZA_CIERRE_MS` | provisional; medir con la máquina armada |
| `JOG_LEASE_MS` | 300 ms (propuesto para Doblar/Retornar manual) |
