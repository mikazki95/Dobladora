/*
 * Dobladora HMI - firmware PIC18F4550
 * Primer hito: USB CDC + heartbeat + PING/ACK/DONE/ERROR.
 *
 * La pila USB CDC es la de Microchip / plantilla de Dilshan R Jayakody
 * (ver LICENSE y pic/README.md).
 */

#include "sysconfig.h"

#include <xc.h>
#include <stdbool.h>
#include <stdint.h>

#include "protocol.h"
#include "usb_cdc_lib.h"

#define HEARTBEAT_PERIOD_MS 3000u
#define TMR1_RELOAD (65536u - 1500u) /* 1 ms: Fosc/4=12 MHz, prescaler 1:8 */
#define TX_QUEUE_DEPTH 4u

static uint8_t readBuffer[64];
static uint8_t txQueue[TX_QUEUE_DEPTH][PROTO_MAX_FRAME];
static uint8_t txQueueLen[TX_QUEUE_DEPTH];
static uint8_t txHead = 0u;
static uint8_t txTail = 0u;
static uint8_t txCount = 0u;
static bool txBusy = false;

static volatile uint32_t systemMs = 0u;

static void timer1Init(void) {
    T1CON = 0;
    T1CONbits.RD16 = 1;
    T1CONbits.T1CKPS = 3; /* 1:8 */
    TMR1H = (uint8_t)(TMR1_RELOAD >> 8);
    TMR1L = (uint8_t)(TMR1_RELOAD & 0xFFu);
    PIR1bits.TMR1IF = 0;
    PIE1bits.TMR1IE = 1;
    IPR1bits.TMR1IP = 1; /* mismo vector de alta prioridad que USB */
    T1CONbits.TMR1ON = 1;
}

static bool queueFrame(uint8_t node, uint8_t type, uint8_t flags, uint8_t seq,
                       const uint8_t *data, uint8_t len) {
    uint8_t n;

    if (txCount >= TX_QUEUE_DEPTH) return false;

    n = proto_build_frame(txQueue[txTail], node, type, flags, seq, data, len);
    if (n == 0u) return false;

    txQueueLen[txTail] = n;
    txTail = (uint8_t)((txTail + 1u) % TX_QUEUE_DEPTH);
    txCount++;
    return true;
}

static void serviceTx(void) {
    if (txBusy) {
        if (USBUSARTIsTxTrfReady()) {
            txBusy = false;
            txHead = (uint8_t)((txHead + 1u) % TX_QUEUE_DEPTH);
            txCount--;
        }
        return;
    }

    if ((txCount > 0u) && USBUSARTIsTxTrfReady()) {
        putUSBUSART(txQueue[txHead], txQueueLen[txHead]);
        txBusy = true;
    }
}

static void sendAck(const proto_frame_t *frame) {
    (void)queueFrame(PROTO_NODE_PIC, PROTO_TYPE_ACK, 0u, frame->seq, 0, 0u);
}

static void sendDone(const proto_frame_t *frame, uint8_t op) {
    (void)queueFrame(PROTO_NODE_PIC, PROTO_TYPE_DONE, 0u, frame->seq, &op, 1u);
}

static void sendError(const proto_frame_t *frame, uint8_t op, uint8_t code) {
    uint8_t data[2];
    data[0] = op;
    data[1] = code;
    (void)queueFrame(PROTO_NODE_PIC, PROTO_TYPE_ERROR, 0u, frame->seq, data, 2u);
}

static void handleFrame(const proto_frame_t *frame) {
    bool acknowledges;
    uint8_t op;

    if (frame->type != PROTO_TYPE_CMD) return;

    /* NODO es el emisor. Aceptamos órdenes de la HMI o broadcast. */
    if ((frame->node != PROTO_NODE_HMI) &&
        (frame->node != PROTO_NODE_BROADCAST)) return;

    acknowledges = (frame->flags & PROTO_FLAG_ACK_REQ) != 0u;
    if (!acknowledges) return; /* por ahora los comandos de prueba siempre piden respuesta */

    if (frame->len < 1u) {
        sendError(frame, 0u, PROTO_ERR_BAD_LENGTH);
        return;
    }

    op = frame->data[0];
    sendAck(frame);

    if (op == PROTO_CMD_PING) {
        sendDone(frame, op);
    } else {
        sendError(frame, op, PROTO_ERR_UNKNOWN_CMD);
    }
}

void main(void) {
    proto_parser_t parser;
    bool usbReady;
    bool wasReady = false;
    uint8_t hbSeq = 0u;
    uint32_t lastHeartbeatMs = 0u;

    initUSBLib();
    timer1Init();
    proto_parser_init(&parser);

    while (1) {
        usbReady = (isUSBReady() != 0u);

        if (usbReady != wasReady) {
            proto_parser_init(&parser);
            if (usbReady) {
                /* Primer heartbeat inmediatamente después de enumerar. */
                lastHeartbeatMs = systemMs - HEARTBEAT_PERIOD_MS;
                hbSeq = 0u;
            }
            wasReady = usbReady;
        }

        if (usbReady) {
            uint8_t numRead = getsUSBUSART(readBuffer, (uint8_t)sizeof(readBuffer));
            uint8_t i;
            for (i = 0u; i < numRead; ++i) {
                proto_frame_t frame;
                if (proto_parse_byte(&parser, readBuffer[i], &frame)) {
                    handleFrame(&frame);
                }
            }

            {
                uint32_t now = systemMs;
                if ((uint32_t)(now - lastHeartbeatMs) >= HEARTBEAT_PERIOD_MS) {
                    uint8_t hbData[1];
                    hbData[0] = 0x01u; /* estado OPERATIONAL */
                    if (queueFrame(PROTO_NODE_PIC, PROTO_TYPE_HEARTBEAT, 0u,
                                   hbSeq, hbData, 1u)) {
                        hbSeq++;
                        lastHeartbeatMs = now;
                    }
                }
            }
        }

        serviceTx();
        CDCTxService();
    }
}

void __interrupt() mainISR(void) {
    processUSBTasks();

    if (PIR1bits.TMR1IF) {
        PIR1bits.TMR1IF = 0;
        TMR1H = (uint8_t)(TMR1_RELOAD >> 8);
        TMR1L = (uint8_t)(TMR1_RELOAD & 0xFFu);
        systemMs++;
    }
}
