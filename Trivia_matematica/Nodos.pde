historial crearnodo_nuevo_inicio(int a,int b,float result,historial comienzo){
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
