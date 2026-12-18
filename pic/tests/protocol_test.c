#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "protocol.h"

static void test_crc(void) {
    const uint8_t vector[] = {'1', '2', '3', '4', '5', '6', '7', '8', '9'};
    assert(proto_crc16(vector, (uint8_t)sizeof(vector)) == 0x29B1u);
}

static void test_roundtrip(void) {
    const uint8_t payload[] = {0x01u};
    uint8_t bytes[PROTO_MAX_FRAME];
    uint8_t n = proto_build_frame(bytes, PROTO_NODE_PIC, PROTO_TYPE_HEARTBEAT,
                                  0u, 0x07u, payload, 1u);
    assert(n == 11u);
    assert(bytes[0] == PROTO_SYNC1);
    assert(bytes[1] == PROTO_SYNC2);
    assert(bytes[2] == PROTO_VERSION);
    assert(bytes[3] == PROTO_NODE_PIC);
    assert(bytes[4] == PROTO_TYPE_HEARTBEAT);
    assert(bytes[5] == 0u);
    assert(bytes[6] == 0x07u);
    assert(bytes[7] == 1u);
    assert(bytes[8] == 0x01u);

    proto_parser_t parser;
    proto_frame_t frame;
    bool got = false;
    proto_parser_init(&parser);
    for (uint8_t i = 0u; i < n; ++i) {
        got = proto_parse_byte(&parser, bytes[i], &frame);
        if (i + 1u < n) assert(!got);
    }
    assert(got);
    assert(frame.version == PROTO_VERSION);
    assert(frame.node == PROTO_NODE_PIC);
    assert(frame.type == PROTO_TYPE_HEARTBEAT);
    assert(frame.flags == 0u);
    assert(frame.seq == 0x07u);
    assert(frame.len == 1u);
    assert(frame.data[0] == 0x01u);
}

static void test_partial_and_resync(void) {
    const uint8_t payload[] = {0x00u};
    uint8_t bytes[PROTO_MAX_FRAME];
    uint8_t n = proto_build_frame(bytes, PROTO_NODE_HMI, PROTO_TYPE_CMD,
                                  PROTO_FLAG_ACK_REQ, 0xA5u, payload, 1u);
    proto_parser_t parser;
    proto_frame_t frame;
    bool got = false;
    proto_parser_init(&parser);

    /* ruido, un sync incompleto, luego la trama real enviada por pedazos */
    assert(!proto_parse_byte(&parser, 0x12u, &frame));
    assert(!proto_parse_byte(&parser, PROTO_SYNC1, &frame));
    assert(!proto_parse_byte(&parser, 0x77u, &frame));
    for (uint8_t i = 0u; i < n; ++i) {
        got = proto_parse_byte(&parser, bytes[i], &frame);
        if (i + 1u < n) assert(!got);
    }
    assert(got);
    assert(frame.node == PROTO_NODE_HMI);
    assert(frame.type == PROTO_TYPE_CMD);
    assert(frame.flags == PROTO_FLAG_ACK_REQ);
    assert(frame.seq == 0xA5u);
    assert(frame.len == 1u);
    assert(frame.data[0] == 0x00u);

    /* bad CRC must be rejected and parser must recover for the next frame. */
    bytes[n - 1u] ^= 0x01u;
    proto_parser_init(&parser);
    got = false;
    for (uint8_t i = 0u; i < n; ++i) got = proto_parse_byte(&parser, bytes[i], &frame);
    assert(!got);
}

static void test_max_payload(void) {
    uint8_t payload[PROTO_MAX_PAYLOAD];
    uint8_t bytes[PROTO_MAX_FRAME];
    for (uint8_t i = 0u; i < PROTO_MAX_PAYLOAD; ++i) payload[i] = (uint8_t)(i + 1u);
    uint8_t n = proto_build_frame(bytes, PROTO_NODE_HMI, PROTO_TYPE_CMD, 0u, 3u,
                                  payload, PROTO_MAX_PAYLOAD);
    assert(n == PROTO_MAX_FRAME);

    proto_parser_t parser;
    proto_frame_t frame;
    bool got = false;
    proto_parser_init(&parser);
    for (uint8_t i = 0u; i < n; ++i) got = proto_parse_byte(&parser, bytes[i], &frame);
    assert(got);
    assert(frame.len == PROTO_MAX_PAYLOAD);
    assert(memcmp(frame.data, payload, PROTO_MAX_PAYLOAD) == 0);

    /* oversized payload is rejected by the builder. */
    assert(proto_build_frame(bytes, PROTO_NODE_HMI, PROTO_TYPE_CMD, 0u, 3u,
                             payload, PROTO_MAX_PAYLOAD + 1u) == 0u);
}

static void test_zero_payload(void) {
    uint8_t bytes[PROTO_MAX_FRAME];
    uint8_t n = proto_build_frame(bytes, PROTO_NODE_PIC, PROTO_TYPE_ACK, 0u, 9u,
                                  NULL, 0u);
    assert(n == 10u);
    proto_parser_t parser;
    proto_frame_t frame;
    bool got = false;
    proto_parser_init(&parser);
    for (uint8_t i = 0u; i < n; ++i) got = proto_parse_byte(&parser, bytes[i], &frame);
    assert(got);
    assert(frame.len == 0u);
    assert(frame.type == PROTO_TYPE_ACK);
    assert(frame.seq == 9u);
}

int main(void) {
    test_crc();
    test_roundtrip();
    test_partial_and_resync();
    test_max_payload();
    test_zero_payload();
    puts("protocol_test: OK");
    return 0;
}
