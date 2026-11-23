import processing.serial.*;//libreria
import java.io.*;

processing.serial.Serial puerto;//crea un objeto de comunicacion¿



String nombreracha = "racha.txt"; //nombre del guardado y cargado

class historial{
  
  int valor_1;
  int valor_2;
  float resultado;
  
  
  historial siguiente;

}

  historial inicio = null;

class gene{
 
   int  etapa=0,estado=1,progreso=1,seccion=1,escricoma=0,antescoma=1,opcion=0;
   int precontes[] = new int[3];
   float res,contescomple=0;  
    int a,b;
    
}
//declaracion global
    gene general = new gene();


//declaracion de funciones




void setup(){
   size(1024,460);
   frameRate(60);
    
   background(255,255,255);
  
  
  
   puerto = new processing.serial.Serial(this, "COM5", 9600); 
  
  
}



void draw(){
   
  
 int contes;  
 textSize(60);
 fill(0); 
  
  switch(general.opcion){
    case 0:
    text("Trivia matematica",20,60);
    text("1-Nueva partida",20,120);
    text("2-Cargar partida",20,180);
    general.opcion=recibimiento();
  
    
    break;
    
    case 1:    //juego
  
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
  break;    //fin del juego
  case 2:
  
  
  inicio=cargar();
  general.opcion=1;
  general.estado=1;
  
  
  
  
  break;
  default:
  break;
}
  
}
