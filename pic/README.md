# Firmware PIC18F4550 — USB CDC / heartbeat / PING

Primer hito del firmware del PIC para la dobladora. **No controla todavía
válvulas ni encoder**: únicamente enumera el USB de aplicaciones como CDC
(puerto serie virtual), manda el heartbeat y contesta un PING de prueba.

- Micro: PIC18F4550 de la Miuvva, cristal de 8 MHz, PLL a 48 MHz.
- Compilador: **MPLAB XC8 v4.00** (el que ya está instalado). No hace falta
  MPLAB X IDE para compilar; el script usa `xc8-cc.exe` por consola.
- Programador: PICkit2 / MPLAB IDE v8.92; se carga el `.hex` generado.
- USB de **aplicaciones** de la Miuvva: CDC (el otro USB es el programador).

## Compilar

```powershell
cd D:\Trabajo\Dobladora\pic
.\build.ps1
```

o doble clic en `build.bat`.

Resultado:

```text
build\dobladora_pic.hex
```

El script busca XC8 instalado y usa el DFP local mínimo de
`dfp\PIC18F4550_mini_DFP` (subconjunto de Microchip `PIC18Fxxxx_DFP` v1.6.159
para PIC18F4550). Si XC8 no está en una ruta estándar:

```powershell
.\build.ps1 -Xc8 "D:\Program Files\Microchip\xc8\v4.00\bin\xc8-cc.exe"
```

Resultado de la compilación actual: 8062 bytes de programa (24.6 % de 32 KB)
y 744 bytes de RAM (36.3 % de 2 KB). Los warnings que aparecen son de la pila
USB de Microchip, no del código nuevo.

## Grabar con PICkit2

1. Conecta el cable al USB **dedicado al programador** de la Miuvva.
2. Abre MPLAB IDE v8.92 (o el programa PICkit2).
3. Selecciona el dispositivo **PIC18F4550**.
4. Programmer → Select Programmer → PICkit2.
5. Importa `build\dobladora_pic.hex`.
6. Programa y verifica.

El conector USB dedicado a aplicaciones es otro; ese va a la PC (o a la
Orange Pi) para el CDC. Revisa el jumper J1 si la alimentación viene de uno u
otro USB.

## Probar

Windows 10/11 reconoce el CDC como un COM nuevo. En una consola:

```bash
pip install pyserial
cd D:\Trabajo\Dobladora\pic
python host\monitor.py COM5
python host\monitor.py COM5 --ping
```

- Sin `--ping`: muestra el heartbeat inmediato y luego uno cada 3 s.
- Con `--ping`: manda `CMD_PING` y deben aparecer `ACK` y `DONE` con `seq=1`.
- El monitor valida CRC y longitudes; las tramas corruptas se ignoran.

La especificación de la trama y los bytes de ejemplo están en
[PROTOCOLO.md](PROTOCOLO.md).

## Prueba de la lógica del protocolo en la PC

`tests\protocol_test.c` prueba CRC, ida/vuelta de tramas, payload máximo,
payload cero, resincronización y CRC malo. Ya se ejecutó y pasa:

```text
protocol_test: OK
```

Se compiló y ejecutó con el `gcc` de WSL (no es necesario para grabar el PIC).

## Archivos

- `firmware.X\main.c` — configuración de Timer1 (1 ms), heartbeat y PING.
- `firmware.X\protocol.c/.h` — constructor/parser de tramas y CRC16.
- `firmware.X\sysconfig.h` — config bits; `PLLDIV=2` para el cristal de 8 MHz.
- `firmware.X\usb_*.c/.h` — pila USB CDC de Microchip/plantilla de referencia.
- `build.ps1`, `build.bat` — compilación por consola.
- `dfp\` — DFP mínimo local para que XC8 compile el PIC18F4550.
- `host\monitor.py` — monitor/PRUEBA de PING por USB CDC.
- `tests\protocol_test.c` — prueba de lógica del protocolo.
- `LICENSE`, `CREDITS.md` — licencias y atribución de la pila USB.

## Siguiente hito

Agregar al firmware los comandos de pinza (ACK inmediato + DONE cuando el
sensor confirme), el frame `POS` con la posición del encoder y el watchdog de
comunicación. La HMI todavía usa su `SimMachine`; se cambiará después por el
backend USB.

## Nota de licencia

La pila USB CDC viene de la plantilla de Dilshan R Jayakody basada en archivos
de Microchip (Apache-2.0). Los encabezados y el `LICENSE` se conservan; los
cambios están descritos en [CREDITS.md](CREDITS.md).
