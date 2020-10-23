# AVR

## References

https://bohobiom.com/ - great links to learning embedded programming

![](https://images.prismic.io/circuito/8e3a980f0f964cc539b4cbbba2654bb660db6f52_arduino-uno-pinout-diagram.png?auto=compress,format)

bit, nibble (4 bits), byte (8 bits, 2 nibbles)

https://www.nongnu.org/avr-libc/ -> great resource for C libraries for AVR

Read the user manual - nongnu.org/avr-libc/user-manual/pages.html

And check out the library references - https://www.nongnu.org/avr-libc/user-manual/modules.html

Download putty - https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html

## Fuses

## Bit manipulation

https://www.nongnu.org/avr-libc/user-manual/group__avr__sfr.html

```c

#define _BV	(	 	bit	)	   (1 << (bit))

#define cbi(sfr, bit) (!(_SFR_BYTE(sfr) &= _BV(bit)))

#define sbi(sfr, bit) (_SFR_BYTE(sfr) |= _BV(bit))

```

## Peripherals

### GPIO

General purpose input and output

ATMEGA328P
- PORTB (8)
- PORTC (7)
- PORTD (8)
- 23 GPIO pins in total

- PC = analog
- PD = digital
- PB = digital + I2C + ISP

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

```c
// check for pin up or down
(PIND & (1<<INPUTPIN))
```

### USART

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

```c
#define F_CPU 16000000UL

#include <avr/io.h>
#include <util/delay.h>

void setup() {
	UBRR0L = 103; // check 24.11, examples of baud rate settings, table does the math for you
	UCSR0B = (1<<TXEN0); // set status of bit
	UCSR0C = (1<<UCSZ00) | (1<<UCSZ01); // 1 bit of data per transfer 24.12.3
}

int main(void)
{
	setup();
    while (1) 
    {
		while(!(UCSR0A & (1<<UDRE0)));
		UDR0 = 'A';
		_delay_ms(1000);
    }
}
```

With interrupts on receive

```c
#define F_CPU 16000000UL

#include <avr/io.h>
#include <avr/interrupt.h>
#include <util/delay.h>

char receiveChar();
void sendChar(char d);
void sendString(char* d);

void setup() {
	UBRR0L = 103; // check 24.11, examples of baud rate settings, table does the math for you
	UCSR0B |= (1<<TXEN0); // set status of bit
	UCSR0B |= (1<<RXEN0); // receive enable bit
	UCSR0C |= (1<<UCSZ00) | (1<<UCSZ01); // 1 bit of data per transfer 24.12.3
	
	// enabling interrupt
	UCSR0B |= (1 << RXCIE0); // Enable the USART receive Complete interrupt (USART_RXC)
}

int main(void)
{
	setup();
	char value;
	sei();
	
    while (1) 
    {
		_delay_ms(1000);
		sendString("HELLO WORLD");
		sendChar('\n');
    }
}

void sendChar(char data) {
	while(!(UCSR0A & (1<<UDRE0)));
	UDR0 = data;
}

void sendString(char* data) {
	while(*data) {
		sendChar(*data); // access content of pointer
		data++; // access next character in memory
	}
}

char receiveChar() {
	while(!(UCSR0A & (1<<RXC0))); // ready to accept a bit
	return UDR0; // note, it's the same bit that can be sent
}

// interrupt receive byte
ISR(USART_RX_vect) {
	sendChar(UDR0);
}
```


### Interrupts

ISR - special block of code for interrupts

references - https://sites.google.com/site/qeewiki/books/avr-guide/external-interrupts-on-the-atmega328

**Internal interrupt**
- Timer, counter
- ADC
- UART
- I2C

**External interrupt**
- INT0
- INT1
- RESET Pins

SEI - set interrupt pin (global)
CLI - clear interrupt pin (global)

Interrupt Vector - which interrupt to use, 4 bytes.

Interrupt Vector Table - a collection of vectors to use for interrupts

BOOTRST fuse
- 1 unprogrammed 
- 0 programmed

### Timers

Timer0 - 8 bit timer

Timer1 - 16 bit timer

Timer2 - 8 bit timer

Note that each timer can only be in one mode, dictated by the WGM bits. It can be either normal, phase / fast PWM, CTC, and reserved (nothing)

Also, COM0A1 -> compare output mode fast PWM, further declares non-inverting. Non-inverting is typical

Frequency of the clock -> Timer1

Timer1 - TCNT1

TCCR1A and TCCR1B + PRESCALER CLK-> Control logic -> TCNT1 register - which counts the timer. Timer counter control register 1A and 1B

For example, take the 16MHz timer, prescale it and slow down the frequency, or increase the frequency

Take advantage of timer overflow -> read from TCCR1A register to see if it overflowed

```c
#define F_CPU 16000000UL

#include <avr/io.h>

#define LEDPIN PORTD7

// delay
/**
 * period of a clock is 1/F_CPU = 1/16M = 0.0625 micro seconds
 * if we want 1 second, we need to find how many periods that is
 * 1 second / 0.0625 micro seconds / period = 16M period counts per second
 * however, the clock can only hold 65535 values
 * this means, to contain 16M periods within one second and fit that into 2^16 - 1 bit resolution, prescale by 244.144 ...
 * alternatively, estimate by prescaling by 256 or 2^8.
 * TCCR1B, change CS10, CS11, and CS12 prescale bits
 * CS12, CS11, CS10 = 101 = 1024 divider
 * 16M / 1024 prescaler = 15625, this is the number you want to monitor, make sure its a hole number or there is drift
*/ 

void setup() {
	DDRD |= (1<<LEDPIN);
	TCCR1B |= (1<<CS10) | (1<<CS12); //-> divider by 1024
}

int main(void)
{
	setup(); 
	
    while (1) 
    {
		if(TCNT1 > 15625)
		{
			PORTD ^= (1<<LEDPIN);
			TCNT1 = 0; // reset and count again
		}
    }
}
```

**User overflows (non-interrupt)**
```c
void T1delay()
{
	TCCR1B |= (1<<CS10) | (1<<CS12); // pre-scale to 1024, look up datasheet for TCCR1B register
	
	// 15625 counts for 1 second, given 16 MHz and 65535 TCNT1 register holder
	// set prevalue, and wait for overflows
	TCNT1 = 65535 - 15625; // start count from 49910
	
	// require interrupt flag for overflow checking
	// TIFR1 has a TOV (overflow) bit
	while( (TIFR1 & (1<<TOV1)) == 0) {
		// wait
	}
	
	// reset timer
	TCNT1 = 0;
	
	// per the datasheet, this needs to be redefined, because it gets cleared during overflow, and needs to be manually changed
	TIFR1 = (1<<TOV1);
}
```

Use of timer interrupts
- measure incoming signal, equally spaced interval
- calculate time between two events
- sending signal of a specific frequency
- periodically check incoming data

**OCR1A/B** - generates interrupt after number of clock ticks written to it

**TIMSK1** - timer int mask register, sets up the bits, **TIFR** - timer int flag register

```c
#define F_CPU 16000000UL

#include <avr/io.h>
#include <avr/interrupt.h>

void setup() {
	sei(); // turn on global interrupt
	DDRD |= (1<<PORTD7);
	TCCR1B |= (1<<CS10) | (1<<CS12); // 1024 pre-scale value = 15625 cycles per 1 second
	TCCR1B |= (1<<WGM12); // wave form generation mode, CTC mode, clear timer on compare (alternatively from PWM)
	// check wave form generation mode bit description
	// then go under timer counter mode operation
	
	// use which control registers are valid
	// this will configure timer1 for a flag
	TIMSK1 |= (1<<OCIE1A);
	OCR1A = 15625; // constantly comparing against TCNT1. This is the number value that will be compared, you can have also a OCR1B to compare, which can be another interrupt vector
}

int main(void)
{
	setup();
	
    while (1) 
    {
    }
}

// special block of interrupt vector routine
ISR(TIMER1_COMPA_vect) 
{
	PORTD ^= (1<<PORTD7);
}
```

### PWM 

Fast PWM mode - Single slope waveform generation

Phase Correct - Double slope waveform generation

PWN Pins - PD6 PD5 PB1 PB2 PB3 PD3 (6, 5, 9, 10, 11, 3, Arduino pins)

Timer output - OC0A, OC0B, OC1A, OC1B, OC2A, OC2B -> changes these numbers to cut off the TCNT0 during comparison. Increasing OC values, increase the width of the PWM.

Need to work with a timer, TCNT, and if comparing, against OCR (output compare register)

Note, Timer0 is good for PWM, and Timer1 is good for normal CTC timer execution. Timer2 (8-bit) could be good for another PWM.

**Fast PWM mode**

![](https://lh3.googleusercontent.com/proxy/heLlY8jdONH6j0B4sIGAtNePng_w0_E3Gd3gaJvOQqcAC_U7cbwgjvxa5GRzij6Dhl0JFrqAu2nBZU3F43t2kl8Tn21zxeLUtGjkn5jLGPflr_8cOwH_QTIJcs2N)

**Phase Correct mode**

![](https://lh3.googleusercontent.com/proxy/IhS5I__C0aoyVfmUF9Ic2rOnS7OMNlzMBJDmKks28JZG8lV2pkaiC_fGvxWbWeFirlp6c2vNUG6w9bGlD5IsgmYNoKsnyE-RoXvkJ7Nuvd2kwLSLlR8OZTJL3fj0)

**Inverting and non-inverting modes**
> Inverted mode is where the pulse happens at the end of the period. Non-Inverted mode is where the pulse happens at the beginning of the period. <br>
> In inverted mode, the signal will jump up to 5v (creating the start of the pulse) when the timer/counter hits the OCR1A (Output Compare Register) value. In non-inverted mode, the signal starts at 5v and jumps down to 0v when the timer/counter hits the OCR1A value. <br>
> To set the output mode to inverted mode, the COM1A1 and COM1A0 bits are set. To set the output mode to non-inverted mode, the COM1A1 bit is set, but the COM1A0 is not set. <br>
> Inverting mode, and non-inverting mode

```c
// quick setup
void enablePWM() {
	TCCR0A |= (1<<WGM00) | (1<<WGM01); // enable timer0, in fast PWM mode
	TCCR0A |= (1<<COM0A1); // counter in non-inverting mode, this sets the comparison, output compare
	TCCR0B |= (1<<CS00); // pre-scalers, none
}

// ... set PWM compare
OCR0A = brightness; // where brightness is a 8 bit value
```

```c
#define F_CPU 16000000UL

#include <avr/io.h>
#include <util/delay.h>


uint8_t brightness = 0;

void setup() {
	DDRD |= (1<<PORTD6);
	TCCR0A |= (1<<WGM00) | (1<<WGM01); // timer0 and fast PWM mode
	TCCR0A |= (1<<COM0A1);
	TCCR0B |= (1<<CS00); // do not prescale the clock
}

int main(void)
{
	setup();
    while (1) 
    {
		for (brightness=0; brightness<255; brightness++) {
			OCR0A = brightness; // sets the max PWM width, during compares
			_delay_ms(10);
		}
		for (brightness=255; brightness>0; brightness--) {
			OCR0A = brightness;
			_delay_ms(10);
		}
    }
}
```

### ADC

In single conversion mode, need to set pre-scaler (50-200kHz), initiatie conversation, and read from ADC, or pick channel.

```c
void initADC()
{
	// ADMUX = 0x00; // AREF, internal VREF turned off
	ADMUX |= (1<<REFS0); // AVCC with external capacitor at AREF pin, connected to 5V or 3V
	
	// set pre-scalar
	// should be between 50-200kHz
	// divide by 128, so 16MHz -> 125Hz, right in the middle
	ADCSRA |= (1<<ADPS2) | (1<<ADPS1) | (1<<ADPS0); // ADC control status register	
	
	// enable the ADC
	ADCSRA |= (1<<ADEN); // automatically uses ADC0 pin
}

uint16_t readADC() 
{
	// start conversion
	ADCSRA |= (1<<ADSC);
	
	// return the value stored in this register, 10-bit value by default, stored in 16-bit
	return ADC; 
}
```

picking a specific channel

```c
// read specific channel
uint16_t readADC(uint8_t channel) 
{
	// modulo to lower 3 bits, so between 0-7
	// use a bit mask to keep the original lower 3 bits
	channel = channel & 0b00000111; 
	
	// select ADMUX pin
	/**
	 * ADC0 - ADC7 go from binary 0000 to 0111
	 * ADCMUX is offset by 0xfc
	 */
	ADMUX = (ADMUX & 0xf8); // this clears the last 3 bits, which is the ADC0-7 pins
	ADMUX |= channel; // choose the pin from ADC0-7, which is 0000 to 0111
	
	// start conversion
	ADCSRA |= (1<<ADSC); 
	
	// wait until conversion is finished
	while(ADCSRA & (1<<ADSC));
	
	// return register value
	return ADC;
}
```

### EEPROM