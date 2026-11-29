void mostrar_lista(historial start){//muestra la lista de preguntas de la partida actual
  int repeticion,contes=0,fila=0;
  contes=recibimiento();
  
    text("1-volver",20,60);
    text("2-siguiente pagina",20,120);
    text("3-anterior pagina",20,180);
    text((pagina_historial/3)+1,800,400);
    
    
    
  for(repeticion=0;repeticion<pagina_historial;repeticion++){
    if(start!=null){
   start=start.siguiente; 
    }
  }
  
  while (start!=null&&fila<3){
      
    text(start.valor_1,200+(fila*200),250);    
    text(start.valor_2,200+(fila*200),300);
    text(start.resultado,200+(fila*200),350);
    
    fila=fila+1;
    start=start.siguiente;
  }
  if(contes==1){
    
   general.estado=3;
   
  }else if(contes==2){
   
   pagina_historial=pagina_historial+3;
  }else if(contes==3&&pagina_historial>=3){
    
   pagina_historial=pagina_historial-3;
    
  }
  
  
  
  
  
  
  
  
  
  
}
