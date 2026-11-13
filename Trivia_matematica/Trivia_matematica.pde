import processing.serial.*;//libreria

Serial puerto;//crea un objeto de comunicacion¿


class historial{
  
  
}

class gene{
 int  etapa=0,estado=1,progreso=1,contescomple=0,precontes,seccion=1; 
  float a,b,res;  


}
//declaracion global
gene general = new gene();


//declaracion de funciones





void setup(){
 size(640,460);
  frameRate(60);
    
  background(255,255,255);
  
  
  
  puerto = new Serial(this, "COM5", 9600);
  
  
}



void draw(){
   
  
  int contes;  
   textSize(60);
  fill(0); 
  
  

  
  switch(general.estado){
   
  case 1:
  general.contescomple=0;
  pregunta();
 
  
  break;
  
  case 2:
  contes=0;
  mostrar(general.contescomple);
  
  
  Respuesta(contes);
  
  break;
  
  
  case 3:
 
  espera();
 
  break;
  
  default:
  
  break;
  }
  
}

void pregunta(){
  
  
  
  switch(general.seccion){
  case 1:
  do{
  general.a=int(random(general.etapa+2));
  }while(general.a==0);
  general.b=int(random(general.etapa+2));
  
  general.res=general.a+general.b;
  
  general.seccion=2;
  
  break;
  case 2:
 
  do{
  general.a=int(random(general.etapa+10));
  }while(general.a==0);
    do{
  general.b=int(random(general.etapa+1));
  }while(general.a<=general.b);
  
  general.res=int(general.a-general.b);
  general.seccion=1;
  break;
  
  
  }
 general.etapa=general.etapa+1;
  
  general.estado=2;
  
}


void Respuesta(int contes){
     
    
    
    contes=recibimiento();
    if(contes<=9&&contes!=0){
      general.contescomple=general.contescomple*10; 
     general.contescomple=general.contescomple+contes; 
   
  
}
else if(contes==14){
       
  general.contescomple=int(general.contescomple/10); 
      
   
  
}
else if(contes==11){
  
  general.contescomple=general.contescomple*10;
   
  
}
    
    
    if(general.res==general.contescomple){
      
        text("correcto",20,200);
        
      general.res=1;
        general.a=1;
      general.b=1;
    general.estado=3;
    
  }
   
  
  
  
  
}



void espera(){
   int contes=0;
  
  
  
    contes=recibimiento();
    if(contes==16){
    general.estado=1;
  general.progreso=general.progreso+1;  
    }
  
  
 
  
}
int recibimiento() {
    int valor=0;
  String dato = puerto.readStringUntil('\n');

  if (dato != null) {
  
    dato = trim(dato);

    valor = int(dato);

   background(255); 
  }
  
  return(valor);
}

void mostrar(int contes){
 
  switch(general.estado){
     case 1: 
     
     break;
     case 2: 
   
   
   
    text(int(general.a),300,200);
    text(int(general.b),300,250);
    if(general.seccion==2){
     text("+",260,250); 
    }
    if(general.seccion==1){
     text("-",260,250); 
    }
    if(contes!=0){
    text(contes,300,300);
    }
    
    
    
    
    break; 
    case 3: 
    
    break;
    
    
  }
  
  
  
}
