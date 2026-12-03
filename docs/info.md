## How it works

Press the button and the chip sends one line over UART (115200 8N1, 10 MHz clock).
A free-running LFSR picks the line at the moment of the press.

| Line | Chance |
|---|---|
| Holy: 37.388,-121.964 Heresy: 37.383,-121.970 | 1/8 |
| Itanium the GOAT | 1/8 |
| RISC? No thanks... | 1/8 |
| I use Arch, btw. | 1/8 |
| Wish I was 18A. | 1/2 |

`uo[1]` is high while sending. `uo[2]` is high when one of the first four lines was picked.
This is a parody project and is not affiliated with Intel.

## How to test

1. Set the clock to 10 MHz and reset the design.
2. Open a serial terminal on the UART at 115200 baud.
3. Pulse `ui[0]` high for at least 30 ms, then release it.

## External hardware

A button (or the demo board input switch) and a USB-UART adapter.
