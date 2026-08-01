
#include <pic.h>
#include <htc.h>
void delay (int);
void main()
{
	while(1)
	{
	TRISC=0X00;
	int A[]={0X3F,0X06,0X5B,0X4F,0X66,0X6D,0X7D,0X07,0X7F,0X6F};
	for(int i=0;i<10;i++)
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
		