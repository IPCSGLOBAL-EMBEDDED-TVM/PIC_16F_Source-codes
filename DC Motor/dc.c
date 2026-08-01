#include <pic.h>
#include <htc.h>
void delay (int);

void main()
{
	while(1)
	{
		TRISC=0X00;
		PORTC=0X01;
		delay(5000);
		PORTC=0X02;
		delay(5000);
		PORTC=0X00;
		delay(5000);
		}
		}
		void delay(int a)
		{
			int i;
			for(i=0;i<=a;i++);
			}
		
		