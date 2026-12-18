# Créditos y cambios

## Pila USB CDC

- Plantilla: [dilshan/pic18f4550-usb-cdc](https://github.com/dilshan/pic18f4550-usb-cdc),
  Apache License 2.0. Incluye la pila USB CDC de Microchip Technology Inc.
- Se conservan los avisos de copyright y el `LICENSE`.
- Cambios locales: `PLLDIV=2` para el cristal de 8 MHz, se quitó el include
  `conio.h` (XC8 4 lo marca obsoleto), se cambiaron los strings del
  descriptor USB a "Dobladora" / "PIC18F4550 HMI", y se reemplazó `main.c`
  por la aplicación de heartbeat/PING/protocolo propio.

## DFP local

- `dfp/PIC18F4550_mini_DFP` es un subconjunto del DFP de Microchip
  `PIC18Fxxxx_DFP` v1.6.159, limitado a los archivos necesarios para
  PIC18F4550 (cabecera, mapa, datos de configuración y archivos comunes).
  Solo se usa para compilar desde consola con XC8 v4.00.

## Código nuevo

- `firmware.X/protocol.c/.h`: protocolo propio de tramas (no CANopen).
- `firmware.X/main.c`: aplicación USB CDC, Timer1, heartbeat y PING.
- `host/monitor.py`: monitor/PRUEBA de la PC.
- `tests/protocol_test.c`: prueba de lógica del protocolo.
