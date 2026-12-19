#ifndef PROTOCOL_H
#define PROTOCOL_H

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Protocolo UART/USB-CDC propio, inspirado en la arquitectura de CANopen.
 *
 * Trama:
 *   AA 55 | VER | NODO | TIPO | FLAGS | SEQ | LEN | DATOS... | CRC16
 *
 * - NODO es el nodo que emite la trama (1 = PIC, 2 = HMI).
 * - CRC16 es CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF), sobre
 *   VER..ultimo byte de DATOS, enviado en little-endian (low byte primero).
 * - El campo FLAGS bit 0 (PROTO_FLAG_ACK_REQ) lo usa la HMI en CMD para
 *   pedir ACK/DONE/ERROR.
 */

#define PROTO_SYNC1                 0xAAu
#define PROTO_SYNC2                 0x55u
#define PROTO_VERSION               0x01u

#define PROTO_NODE_PIC              0x01u
#define PROTO_NODE_HMI              0x02u
#define PROTO_NODE_BROADCAST        0x00u

#define PROTO_TYPE_HEARTBEAT        0x01u
#define PROTO_TYPE_CMD              0x10u
#define PROTO_TYPE_ACK              0x11u
#define PROTO_TYPE_DONE             0x12u
#define PROTO_TYPE_ERROR            0x13u
#define PROTO_TYPE_POS              0x20u
#define PROTO_TYPE_EMERGENCY        0x80u

#define PROTO_FLAG_ACK_REQ          0x01u

#define PROTO_CMD_PING              0x00u

#define PROTO_ERR_UNKNOWN_CMD       0x01u
#define PROTO_ERR_BAD_LENGTH        0x02u

#define PROTO_MAX_PAYLOAD           32u
#define PROTO_MAX_FRAME             (10u + PROTO_MAX_PAYLOAD)

typedef struct {
    uint8_t version;
    uint8_t node;
    uint8_t type;
    uint8_t flags;
    uint8_t seq;
    uint8_t len;
    uint8_t data[PROTO_MAX_PAYLOAD];
} proto_frame_t;

/* Parser incremental: alimentar con cada byte recibido. */
typedef struct {
    uint8_t state;
    uint8_t pos;
    uint8_t len;
    uint8_t crcLow;
    uint8_t buf[6u + PROTO_MAX_PAYLOAD]; /* cabecera sin sync + datos */
} proto_parser_t;

uint16_t proto_crc16(const uint8_t *data, uint8_t len);

void proto_parser_init(proto_parser_t *parser);

/* Devuelve true cuando acaba de completarse una trama valida. */
bool proto_parse_byte(proto_parser_t *parser, uint8_t byte, proto_frame_t *out);

/* Construye una trama en out. Devuelve su longitud o 0 si el payload es muy grande. */
uint8_t proto_build_frame(uint8_t *out, uint8_t node, uint8_t type, uint8_t flags,
                          uint8_t seq, const uint8_t *data, uint8_t len);

#ifdef __cplusplus
}
#endif

#endif /* PROTOCOL_H */
