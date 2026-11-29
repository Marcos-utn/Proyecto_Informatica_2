void pregunta(){                                        //pregunta
  
  
  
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
  
  general.estado=4;
  //reinicio de la posicion de los numeros
  movimiento_a.x = 300;
    movimiento_a.y = 200;
     movimiento_a.velocidadX = 4;
    movimiento_a.velocidadY = 0;
    
    movimiento_b.x = 300;
    movimiento_b.y = 250;
    movimiento_b.velocidadX = 4+(general.etapa/7)*2;
    movimiento_b.velocidadY = 0;
    
    
    
  
  
  
  
}


void Respuesta(int contes){          //respuesta
     
    
    
    contes=recibimiento();
    
    if(contes==15){
    if(general.escricoma==0){  
    general.escricoma=1;
    }
    else if(general.escricoma==1){
    general.escricoma=0;
    }
    }
    if(general.escricoma==0){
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
}else {                                          //antes de la coma
  if(contes<=9&&contes!=0&&general.antescoma<=3){
       
     general.contescomple=general.contescomple+contes*pow(0.1,general.antescoma); 
   general.precontes[general.antescoma-1]=contes;
   general.antescoma=general.antescoma+1;
  
}
if(contes==14){
       general.antescoma=general.antescoma-1;
     general.contescomple=general.contescomple-general.precontes[general.antescoma-1]*pow(0.1,general.antescoma); 
   
  
}

}
    
    if(general.res==general.contescomple){ //Respuesta correcta
      
       
        
      
    general.estado=3;
    general.antescoma=1;
    inicio=crearnodo_nuevo_inicio(general.a,general.b,general.res,inicio);
   
    
  }
   
  
  
  
  
}



void espera(){
   int contes=0;
  
   text("correcto",20,60);
   text("Precione 16 para continuar",20,120);
   text("Precione 15 ver historial",20,180);
   text("Precione 13 para guardar",20,240);
  
    contes=recibimiento();
    
    pagina_historial=0;//nesesario para listas
    
    if(contes==16){
      general.estado=1;
     
    
    }
     else if(contes==13){
       
       
       
       guardar(general.etapa,inicio);
       general.opcion=0;
       general.estado=1;
       general.etapa=0;
    }
  else if(contes==15){
   general.estado=5; 
    
  }
}


void mostrar(float contes){    //muestra los resultados
 
  switch(general.estado){
     case 1: 
     
     break;
     case 2: 
   
   
   text("pregunta:",20,60);
   text(general.etapa,270,60);
   
   
   
   if(general.etapa%7==0){//cada 7 preguntas
   //movimiento de a
    movimiento_a.velocidadY += movimiento_a.gravedad;

  // Actualizamos posición
  movimiento_a.x += movimiento_a.velocidadX;
  movimiento_a.y +=   movimiento_a.velocidadY;

  // Rebote contra el suelo
  if (  movimiento_a.y > 460) {
      movimiento_a.y = 460;
      movimiento_a.velocidadY =   -movimiento_a.velocidadY * 0.9;
  }

  // Rebote contra las paredes
  if (  movimiento_a.x > 980 ||   movimiento_a.x < 0) {
      movimiento_a.velocidadX = -movimiento_a.velocidadX;
  }

  
  
    //movimiento de b
    movimiento_b.velocidadY += movimiento_b.gravedad;

  // Actualizamos posición
  movimiento_b.x += movimiento_b.velocidadX;
  movimiento_b.y +=   movimiento_b.velocidadY;

  // Rebote contra el suelo
  if (  movimiento_b.y > 460) {
      movimiento_b.y = 460;
      movimiento_b.velocidadY =   -movimiento_b.velocidadY * 0.9;
  }

  // Rebote contra las paredes
  if (  movimiento_b.x > 980 ||   movimiento_b.x < 0) {
      movimiento_b.velocidadX = -movimiento_b.velocidadX;
  }
   }
  fill(0);
  
  
  
  
  text(int(general.a),   movimiento_a.x,   movimiento_a.y);
  text(int(general.b),   movimiento_b.x,   movimiento_b.y);
    
    
    
    
    
   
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
