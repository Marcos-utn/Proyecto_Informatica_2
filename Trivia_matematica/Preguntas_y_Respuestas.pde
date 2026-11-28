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
