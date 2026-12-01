historial crearnodo_nuevo_inicio(int a,int b,float result,historial comienzo){//crea la lista poniendo el nodo creado al inicio
  historial nuevo =new historial();
 
  nuevo.valor_1=a;
  nuevo.valor_2=b;
  nuevo.resultado=result;
  if(comienzo==null){
  comienzo=nuevo;
  nuevo.siguiente=null;
  }
  else{
   
    
    nuevo.siguiente=comienzo;
  comienzo=nuevo;
}
return(comienzo);
}


historial crearnodo_nuevo_final(int a,int b,float result,historial comienzo){//crea la lista poniendo el nodo creado al final
  historial nuevo =new historial();
 historial temp =new historial();
 temp=comienzo;
  nuevo.valor_1=a;
  nuevo.valor_2=b;
  nuevo.resultado=result;
  if(comienzo==null){
  comienzo=nuevo;
  nuevo.siguiente=null;
  }
  else{
   
 while(temp.siguiente!=null){   
temp=temp.siguiente;

 }
 temp.siguiente=nuevo;
}
return(comienzo);
}
