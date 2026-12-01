 import processing.serial.*;//libreria
import java.io.*;

processing.serial.Serial puerto;//crea un objeto de comunicacion¿



String nombreracha = "racha.txt"; //nombre del guardado y cargado
String nombrehistorial = "historico.txt";
class historial{
  
  int valor_1;
  int valor_2;
  float resultado;
  
  
  historial siguiente;

}

  

class gene{
 
   int  etapa=0,estado=1,progreso=1,seccion=1,escricoma=0,antescoma=1,opcion=0;
   int precontes[] = new int[3];
   float res,contescomple=0;  
    int a,b;
    
}


class movi{ //metodo numerico
  
  float x;
float y;

float velocidadX;
float velocidadY;

float gravedad;

void mover(){//incremento en la velocidad
//movimiento de a
    velocidadY += gravedad;

  // Actualizamos posición
  x += velocidadX;
  y += velocidadY;
}
void choque(float decremento){// inversion de la velocidad con el choque
// Rebote contra el suelo
  if (  y > 460) {
      y = 460;
      velocidadY =   -velocidadY * decremento;
  }

  // Rebote contra las paredes
  if (  x > 980 ||   x < 0) {
      velocidadX = -velocidadX;
  }
}
}



//declaracion global
    historial inicio = null;
    gene general = new gene();
    movi movimiento_a = new movi(); 
    movi movimiento_b = new movi();
    
    


//Variables extras
int pagina_historial=0;//para las paginas del historial

int ultimoenviado=-1;










void setup(){
   size(1024,460);
   frameRate(60);
    
   background(255,255,255);
  
  
  
   puerto = new processing.serial.Serial(this, "COM5", 9600); 
  
  movimiento_a.x = 300;
    movimiento_a.y = 200;
     movimiento_a.velocidadX = 4;
    movimiento_a.velocidadY = 0;
    movimiento_a.gravedad = 0.5;
    
    movimiento_b.x = 300;
    movimiento_b.y = 250;
    movimiento_b.velocidadX = 4;
    movimiento_b.velocidadY = 0;
    movimiento_b.gravedad = 0.5;
    
  
  
  
}
int t=0;


void draw(){
 background(255);  
  
 int contes;  
 textSize(60);
 fill(0); 
 
 

 
 
 
 
 
 
  switch(general.opcion){
    case 0:
    text("Trivia matematica",20,60);
    text("1-Nueva partida",20,120);
    text("2-Cargar partida",20,180);
    text("3-Mostrar historial de preguntas",20,240);
    
    general.opcion=recibimiento();
    
      envio(21);
  
    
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
  
        envio(22);
        Respuesta(contes);
  
        break;
  
  
        case 3:
       envio(23);
        espera();
 
        break;
        case 4:
        
        historico_preguntas();
        
        break;
        
        case 5:
        mostrar_lista(inicio);
        envio(24);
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
  case 3:
   mostrar_historico();
   envio(24);
  break;
  default:
  general.opcion=0;
  break;
}
  
}
