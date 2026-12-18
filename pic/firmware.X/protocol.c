#include "protocol.h"

enum {
    PARSER_WAIT_SYNC1 = 0,
    PARSER_WAIT_SYNC2,
    PARSER_HEADER,
    PARSER_PAYLOAD,
    PARSER_CRC_LOW,
    PARSER_CRC_HIGH
};

uint16_t proto_crc16(const uint8_t *data, uint8_t len) {
    uint16_t crc = 0xFFFFu;
    uint8_t i;
    uint8_t bit;

    for (i = 0u; i < len; ++i) {
        crc ^= (uint16_t)((uint16_t)data[i] << 8);
        for (bit = 0u; bit < 8u; ++bit) {
            if (crc & 0x8000u) {
                crc = (uint16_t)((crc << 1) ^ 0x1021u);
            } else {
                crc = (uint16_t)(crc << 1);
            }
        }
    }
    return crc;
}

void proto_parser_init(proto_parser_t *parser) {
    parser->state = PARSER_WAIT_SYNC1;
    parser->pos = 0u;
    parser->len = 0u;
    parser->crcLow = 0u;
}

bool proto_parse_byte(proto_parser_t *parser, uint8_t byte, proto_frame_t *out) {
    uint8_t i;
    uint16_t expected;
    uint16_t received;

    switch (parser->state) {
        case PARSER_WAIT_SYNC1:
            if (byte == PROTO_SYNC1) parser->state = PARSER_WAIT_SYNC2;
            return false;

        case PARSER_WAIT_SYNC2:
            if (byte == PROTO_SYNC2) {
                parser->state = PARSER_HEADER;
                parser->pos = 0u;
            } else if (byte != PROTO_SYNC1) {
                parser->state = PARSER_WAIT_SYNC1;
            }
            return false;

        case PARSER_HEADER:
            parser->buf[parser->pos++] = byte;
            if (parser->pos < 6u) return false;

            if (parser->buf[0] != PROTO_VERSION) {
                parser->state = PARSER_WAIT_SYNC1;
                return false;
            }
            parser->len = parser->buf[5];
            if (parser->len > PROTO_MAX_PAYLOAD) {
                parser->state = PARSER_WAIT_SYNC1;
                return false;
            }
            parser->state = (parser->len == 0u) ? PARSER_CRC_LOW : PARSER_PAYLOAD;
            return false;

        case PARSER_PAYLOAD:
            parser->buf[parser->pos++] = byte;
            if (parser->pos >= (uint8_t)(6u + parser->len)) {
                parser->state = PARSER_CRC_LOW;
            }
            return false;

        case PARSER_CRC_LOW:
            parser->crcLow = byte;
            parser->state = PARSER_CRC_HIGH;
            return false;

        case PARSER_CRC_HIGH:
            expected = proto_crc16(parser->buf, (uint8_t)(6u + parser->len));
            received = (uint16_t)parser->crcLow | ((uint16_t)byte << 8);
            parser->state = PARSER_WAIT_SYNC1;
            if (expected != received) return false;

            out->version = parser->buf[0];
            out->node = parser->buf[1];
            out->type = parser->buf[2];
            out->flags = parser->buf[3];
            out->seq = parser->buf[4];
            out->len = parser->len;
            for (i = 0u; i < parser->len; ++i) {
                out->data[i] = parser->buf[6u + i];
            }
            return true;

        default:
            parser->state = PARSER_WAIT_SYNC1;
            return false;
    }
}

uint8_t proto_build_frame(uint8_t *out, uint8_t node, uint8_t type, uint8_t flags,
                          uint8_t seq, const uint8_t *data, uint8_t len) {
    uint8_t i;
    uint16_t crc;

    if (len > PROTO_MAX_PAYLOAD) return 0u;

    out[0] = PROTO_SYNC1;
    out[1] = PROTO_SYNC2;
    out[2] = PROTO_VERSION;
    out[3] = node;
    out[4] = type;
    out[5] = flags;
    out[6] = seq;
    out[7] = len;
    for (i = 0u; i < len; ++i) {
        out[8u + i] = data[i];
    }
    crc = proto_crc16(&out[2], (uint8_t)(6u + len));
    out[8u + len] = (uint8_t)(crc & 0xFFu);
    out[9u + len] = (uint8_t)(crc >> 8);
    return (uint8_t)(10u + len);
}
