#include <pic.h>
#include <htc.h>
void delay (int);
#define LED PORTC
void main()
{
	while(1)00000001
	{
		TRISC=0X00;
		for(int i=1;i<8;i+=2)
		{
			LED=(1<<i);
			delay(5000);
		}
		for(int i=6;i>=0;i-=2)
		{
			LED=(1<<i);
			delay(5000);
		}
	}
}
			void delay(int a)
			{
				int i;
				for(i=0;i<=a;i++);
			}
			