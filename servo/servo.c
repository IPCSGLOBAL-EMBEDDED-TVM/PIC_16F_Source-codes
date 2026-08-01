#include<pic.h>
#define _XTAL_FREQ 20000000
#include <htc.h>

char value = 0;
int on_time ;
int count; 
int pot_value;
void ADC_Init()
{

  ADCON0 = 0x41; 
  ADCON1 = 0xC0;                
}

unsigned int ADC_Read(unsigned char channel)

{

  if(channel > 7) 
    return 0;    
  ADCON0 &= 0xC5; 
  ADCON0 |= channel<<3; 
  __delay_ms(2);
  GO_nDONE = 1; 
  while(GO_nDONE); 
  return ((ADRESH<<8)+ADRESL); 

}
void interrupt timer_isr()

{  

    if(TMR0IF==1)
    {

        TMR0 = 252;                      
        TMR0IF=0;      
        count++;

    } 

    if (count >= on_time)

    {

        RB0=1;  

    }


    if (count >= (on_time+(200-on_time)))

    {

        RB0=0;

        count=0;

    }

}



void main()

{    

 
  TRISB = 0x00; 
  TRISA = 0xFF; 
  ADC_Init(); 

    OPTION_REG = 0b00000100;  
    TMR0=251;      
    TMR0IE=1;       
    GIE=1;         
    PEIE=1;         
    while(1)

    { 

        pot_value = (ADC_Read(4))*0.039;

        on_time = (170-pot_value);

    }
}

