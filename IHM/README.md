# Dobladora HMI (prototipo V1)

HMI en **C++/FLTK** para la dobladora de tubos. Por omisión corre contra un
**backend simulado**: no se necesita el PIC ni la hidráulica para probar la
interfaz y la secuencia. El backend USB-serie está en integración.

Estado: V1 **compilada y probada en WSL** (g++ 15.2, FLTK 1.3.11).

## Firmware del PIC (nuevo)

El firmware base del PIC18F4550 está en [../pic/README.md](../pic/README.md).
Compila con **XC8 v4.00**, enumera el USB CDC de aplicaciones, manda el
heartbeat cada 3 s y responde un PING de prueba. Todavía no controla válvulas
ni encoder. El protocolo está en [../pic/PROTOCOLO.md](../pic/PROTOCOLO.md).

## Compilar (WSL / Orange Pi)

Dependencias (Ubuntu/Debian):

```bash
sudo apt update
sudo apt install -y g++ libfltk1.3-dev libx11-dev
```

Compilar:

```bash
cd /mnt/h/Trabajo/Dobladora/IHM  # o ~/Dobladora/IHM en la Orange Pi
make
./dobladora_hmi                  # ventana de 1024x600
./dobladora_hmi --fullscreen     # pantalla completa
./dobladora_hmi --serial /dev/ttyACM0   # backend USB CDC; ruta explícita (en integración)
./dobladora_hmi --serial                 # busca el PIC en ttyACM* / ttyUSB* por heartbeat
```

En Windows 10, WSL2 no trae WSLg; para ver la ventana X11 usa VcXsrv/Xming
con el `DISPLAY` configurado. En la Orange Pi corre directo sobre su escritorio.

Prueba de lógica del backend simulado:

```bash
make test
```

Al abrir la app, entra a **Operación** y toca **REFERENCIAR EJE (HOME)**.
Después ya se habilitan Sujetar/Soltar y, con la pinza confirmada,
Doblar/Retornar.

### Backend serial (en integración)

La app arranca en simulación. Con `--serial [dispositivo]` usa
`SerialMachine` sobre el USB CDC del PIC (en la Orange Pi normalmente
`/dev/ttyACM0`). En WSL el COM3 de Windows no aparece como `/dev/ttyACM0`;
para probar ahí habría que pasar el USB con usbipd o usar la Orange Pi.

Si se omite la ruta (`--serial`), la app recorre `/dev/ttyACM*` y
`/dev/ttyUSB*`, escucha un heartbeat válido con `NODO=1` y usa ese puerto.
El chip de enlace de la cabecera muestra `SIM` (amarillo), `PIC` (verde, con
heartbeat recibido) o `PIC OFF` (rojo, modo serial sin heartbeat). Tras la
autobúsqueda puede tardar hasta 3 s en llegar el siguiente heartbeat.

**Todavía no sirve para operar la máquina:** el firmware actual del PIC solo
manda `HEARTBEAT` y responde `PING`; el backend serial de la HMI ya tiene
esbozados los comandos `SET_TARGET`, `HOME`, `CLAMP`, `JOG`, `START_AUTO` y
`STOP`, pero esos comandos y la telemetría de posición/estado aún no están
implementados en el PIC. En modo serial solo se puede confirmar
`PIC ONLINE`/`PIC OFFLINE` por el heartbeat.

## Qué incluye la V1

- Menú principal de 1024x600 con mosaicos: Operación, Pruebas, Recetas y Alarmas.
- Pantalla de **Operación**:
  - Eje manual: Sujetar, Soltar, Doblar y Retornar (Doblar/Retornar se mantienen presionados).
  - Modo Manual / Automático (bloqueado mientras la máquina está en movimiento).
  - Referencia de eje (HOME) obligatoria antes de mover.
  - Objetivo editable con teclado numérico táctil; paso de 1° con − / +.
  - Secuencia automática: Pinza → Doblar → Mantener → Retornar → Soltar.
  - Paro de ciclo en software (el paro de emergencia físico es aparte).
- Simulación de:
  - Confirmación de pinza con retardo.
  - Velocidad del eje (18°/s).
  - Retardo de retorno y de despinzado.
- Pantalla de Pruebas protegida con PIN (prototipo: `1234`). Aún es una
  pantalla de "próximamente"; el PIN ya bloquea el acceso.
- Recetas y Alarmas: pantallas de "próximamente"; Alarmas muestra texto dinámico
  si el backend simulado detecta una alarma.

La cabecera muestra **SIM** porque no hay PIC conectado. Cuando se implemente
la comunicación UART, se cambia por la lectura del PIC.

## Capturas reales de la app

No son los mockups: son capturas de la ventana X11 de la app compilada.

- [Menú principal](docs/screenshots/01_menu.png)
- [Operación sin referencia de eje](docs/screenshots/02_operacion_sin_referencia.png)
- [Operación en automático, lista para iniciar](docs/screenshots/03_operacion_auto_listo.png)
- [Operación manual: pinza cerrada y eje a 21.6°](docs/screenshots/04_operacion_manual.png)
- [Ciclo automático doblando con objetivo de 30°](docs/screenshots/05_auto_doblando.png)
- [Ciclo automático terminado](docs/screenshots/06_auto_terminado.png)
- [Teclado táctil de ángulo objetivo](docs/screenshots/07_teclado_objetivo.png)
- [Teclado de PIN](docs/screenshots/08_teclado_pin.png)
- [Pruebas después del PIN correcto](docs/screenshots/09_pruebas_pin_ok.png)

## Integración con el PIC (siguiente etapa)

La intención es que esta misma HMI hable por UART/Modbus RTU con el
PIC18F4550. El PIC hará el control en tiempo real y la HMI solo mostrará y
mandará consignas. El backend simulado (`src/machine.cxx`) se reemplaza por un
`SerialMachine` con el mismo estado observable.

## Estructura

- `src/main.cxx` — ventana, navegación, pantallas y actualización periódica.
- `src/machine.h/.cxx` — estado y simulación de la máquina.
- `src/widgets.h/.cxx` — widgets táctiles dibujados con FLTK.
- `src/theme.h` — colores y utilidades de dibujo (rectángulos redondeados, texto).
- `docs/mockups/` — imágenes de la propuesta visual.
- `docs/screenshots/` — capturas reales de la app.
- `tests/machine_test.cxx` — prueba de la secuencia manual/automática simulada.
- `../pic/` — firmware del PIC18F4550 en C (XC8), pila USB CDC y protocolo.

## Notas de seguridad

La HMI no es el paro de emergencia. En la máquina real, el paro, guardas,
finales de carrera de protección y la alimentación de las válvulas deben
cortarse por hardware. La válvula de pinza a 220 V requiere relé/contactor y
protección; el sensor de pinza cerrada no puede faltar.
