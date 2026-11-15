void crearnodo(int a,int b,float result){
  historial nuevo =new historial();
  historial temp =inicio;
  nuevo.valor_1=a;
  nuevo.valor_2=b;
  nuevo.resultado=result;
  if(inicio==null){
  inicio=nuevo;
  nuevo.siguiente=null;
  }
  else{
   while(temp.siguiente!=null){
    temp=temp.siguiente; 
   }
    temp.siguiente=nuevo;
    nuevo.siguiente=null;
  
}
}
