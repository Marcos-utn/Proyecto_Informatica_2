
class botones{
  public:
 int pin_ida=2;
  int pin_vuelta=6;
  
  
};
botones general;



void setup()
{
  Serial.begin(9600);
  pinMode(general.pin_vuelta, INPUT_PULLUP);
  	
  pinMode(general.pin_vuelta+1, INPUT_PULLUP);
    
  pinMode(general.pin_vuelta+2, INPUT_PULLUP);
    
  pinMode(general.pin_vuelta+3, INPUT_PULLUP);
    
  
  
  	pinMode(general.pin_ida, OUTPUT);
  		digitalWrite(general.pin_ida, HIGH);
   	pinMode(general.pin_ida+1, OUTPUT);
  		digitalWrite(general.pin_ida+1, HIGH);
   	pinMode(general.pin_ida+2, OUTPUT);
  		digitalWrite(general.pin_ida+2, HIGH);
  	pinMode(general.pin_ida+3, OUTPUT);
 		digitalWrite(general.pin_ida+3, HIGH); 
 
  pinMode(10,OUTPUT);
  pinMode(11,OUTPUT);
  pinMode(12,OUTPUT);  
  
  


} 


int fila=0;
int estado=1;
long int tiempo=0;
int actual=1;

void loop()
{
  
  int dato=0;
  int datopro=0;
  
  dato=lectura(fila);
  
  

  if(dato!=0){
    Serial.println(dato);
    do{
    dato=lectura(fila);
    }
    while(dato!=0);
  }

  
  fila=fila+1;
  if(fila>=4){
    fila=0;
  }

  recibimiento();
  
  leds();
  
}

int lectura(int fila){ //lee el teclado y regresa un numero
 	int dato=0;
  
  digitalWrite(general.pin_ida+fila,LOW);
  if(digitalRead(general.pin_vuelta)==LOW){
   dato=(3*fila)+1; 
  }
  else if(digitalRead(general.pin_vuelta+1)==LOW){
   dato=(3*fila)+2; 
  }
  
  else if(digitalRead(general.pin_vuelta+2)==LOW){
   dato=(3*fila)+3; 
  }
  
  else if(digitalRead(general.pin_vuelta+3)==LOW){
   dato=(fila)+13; 
  }
digitalWrite(general.pin_ida+fila,HIGH);
  
  return(dato);
}

void recibimiento(){ //recibe lo que se envie dede prosessing, reinicia los leds y cambia el estado

int datopro=0;

if (Serial.available() > 0) {
  
    datopro = Serial.read();
  digitalWrite(10,LOW);
  digitalWrite(11,LOW);
  digitalWrite(12,LOW);
  tiempo=0;
  }

  if(datopro==21){
    estado=1;

  }else if(datopro==22){
    estado=2;
    
  }else if(datopro==23){
    estado=3;
    
  }else if(datopro==24){
    estado=4;
    
  }


}
void leds(){ //cambia los leds dependiendo del estado actual

if(estado==1){
    digitalWrite(10,HIGH);
  digitalWrite(11,HIGH);
  digitalWrite(12,HIGH);

  actual=21;
  }else if(estado==2){

    if(millis()>tiempo){
    digitalWrite(10,LOW);
      digitalWrite(11,LOW);
      digitalWrite(12,LOW);
      
      tiempo=millis()+4000;
    }else if(millis()>tiempo-1000){
      digitalWrite(12,HIGH);
      

    }else if(millis()>tiempo-2000){
      digitalWrite(11,HIGH);
  }else if(millis()>tiempo-3000){
      digitalWrite(10,HIGH);
  }
  actual=22;
  }else if(estado==3){
    if(millis()>tiempo){
      digitalWrite(10,LOW);
      digitalWrite(11,LOW);
      digitalWrite(12,LOW);
      tiempo=millis()+2000;
    }else if(millis()>tiempo-1000){
      digitalWrite(10,HIGH);
      digitalWrite(11,HIGH);
      digitalWrite(12,HIGH);
    }
    
  actual=23;
  }else if(estado==4){
    if(millis()>tiempo){
      digitalWrite(10,LOW);
      digitalWrite(11,LOW);
      digitalWrite(12,LOW);
      tiempo=millis()+4000;
    }else if(millis()>tiempo-2000){
      digitalWrite(10,HIGH);
      digitalWrite(11,HIGH);
      digitalWrite(12,HIGH);
    }
  actual=24;
  }


}