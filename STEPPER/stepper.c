#include <pic.h>
#include <htc.h>
void delay (int);

void main()
{
	while(1)
	{
		TRISC=0X00;
		
		int A[]={0X01,0X03,0X02,0X06,0X04,0X0C,0X08,0X09};
		for(int i=0;i<8;i++)
		{
			PORTC=A[i];
			delay(5000);
		}
	}
}
void delay(int a)
{
	int i;
	for(i=0;i<=a;i++);
}
	