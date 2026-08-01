#include <pic.h>
#include <htc.h>
void delay (int);

void main()
{
	while(1)
	{
		TRISC=0X00;
		TRISB=0X00;
		int A[]={0X01,0X02,0X00};
		int B[]={0X01,0X03,0X02,0X06,0X04,0X0C,0X08,0X09};
		for(int i=0;i<=2;i++)
		{
		  if(A[i]==0x01)
		  { 
			for(int i=0;i<=3;i++)
			{
			PORTC=0X01;
            delay(5000);
			PORTB=B[i];
			delay(1000);
			}
			}
		if(A[i]==0x02)
		  { 
			for(int i=4;i<=7;i++)
			{
			PORTC=0X02;
            delay(5000);
			PORTB=B[i];
			delay(1000);
			}
		  }
		}
	}
}
void delay(int a)
{
	int i;
	for(i=0;i<=a;i++);
}
	