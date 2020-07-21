# AVR

## GPIO

General purpose input and output

ATMEGA328P
- PORTB (8)
- PORTC (7)
- PORTD (8)
- 23 GPIO pins in total

High sink and source capability (40mA)

- PC6 = RESET
- PB6 = XTAL1
- PB7 = XTAL2


Names

- DDR = Data Direction Register
- PORT = Data Register
- PIN = Port Input

Convention

*RRRRxn*

- RRRR = DDR, PORT, PIN
- x = Port Number (B, C, D) 
- n = Bit Number (0-7)

SBI

CLI

PUD - disables pull-up resistors



```c
// NOTE, since the architecture is 8-bit
// every byte of 1 is written as b00000001
PORTB = (1 << i); // write high to the i'th bit

PORTB |= (1 << i); // add this change, rather than overwrite the entire register

PORTB &= ~(1 << i); // clearing the bit

PORTB ^= (1 << i); // toggle the bit
```

## USART

```c
#include <avr/io.h>
#include <util/setbaud.h>
#include "USART.h"

// initialize USART
void initUSART(void) {
    UBRR0H = UBRRH_VALUE; // requires BAUD to be initialized
    UBRR0L = UBRRL_VALUE; // defined in setbaud.h

    #if USE_2X // enable 2X speed with U2X0 bit
        UCSR0A |= (1 << U2X0);
    #else
        UCSR0A &= ~(1 << U2X0);
    #endif

    UCSR0B = (1 << TXEN0) | (1 << RXEN0); // enable TX and RX bits
    UCSR0C = (1 << UCSZ01) | (1 << UCSZ00); // traditional 8 bits and 1 stop bit

}

```

## EEPROM

## Interrupts

SEI - set interrupt pin (global)
CLI - clear interrupt pin (global)

ISR - special block of code for interrupts

Interrupt Vector - which interrupt to use, 4 bytes.

Interrupt Vector Table - a collection of vectors to use for interrupts

BOOTRST fuse
- 1 unprogrammed 
- 0 programmed

# References

https://bohobiom.com/ - great links to learning embedded programming