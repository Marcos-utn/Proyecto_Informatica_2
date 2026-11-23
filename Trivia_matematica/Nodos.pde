historial crearnodo(int a,int b,float result,historial comienzo){
  historial nuevo =new historial();
  historial temp =comienzo;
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
    nuevo.siguiente=null;
  
}
return(comienzo);
}
