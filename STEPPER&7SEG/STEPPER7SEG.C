#include <pic.h>
#include <htc.h>
void delay (int);

void main()
{
	while(1)
	{
		TRISC=0X00;
		TRISB=0X00;
		int A[]={0X3F,0X06,0X5B,0X4F,0X66,0X6D,0X7D,0X07,0X7F,0X6F};
		int B[]={0X01,0X03,0X02,0X06,0X04,0X0C,0X08,0X09};
		for(int i=0;i<8;i++)
		{
		  for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X01;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X03;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X02;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X06;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X04;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X0C;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X08;
			delay(1000);
			}
			for(int i=0;i<6;i++)
		  {
        	PORTC=A[i];
            delay(5000);
			PORTB=0X09;
			delay(1000);
			}
			}
}
}
	
void delay(int a)
{
	int i;
	for(i=0;i<=a;i++);
}
	