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
  
  general.estado=2;
  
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
    
    if(general.res==general.contescomple){
      
        text("correcto",20,200);
        
      general.res=1;
        general.a=1;
      general.b=1;
    general.estado=3;
    general.antescoma=1;
   
    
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


void mostrar(float contes){
 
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
