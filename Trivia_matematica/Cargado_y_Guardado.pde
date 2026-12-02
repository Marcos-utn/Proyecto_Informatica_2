void guardar(int etapa,historial start){//guarda la lista de preguntas respondidas en esta partida
  
  
   PrintWriter racha;
  racha = createWriter(nombreracha); 
  historial temp=start;
  racha.println(etapa);
  while(temp!=null){
  
    racha.println(temp.valor_1);
    racha.println(temp.valor_2);
    racha.println(temp.resultado);
    temp=temp.siguiente;
  }
  racha.flush();
  racha.close();
}
historial cargar(){//carga la lista de preguntas de la partida actual
  
  BufferedReader racha;
  
  historial start=null;
  
  
  String a,b,res;
  
  racha = createReader(nombreracha);
  if(racha!=null){
  try{ 
    
    general.etapa=int(racha.readLine());
    while ((a=racha.readLine())!=null){
      
      b=racha.readLine();
       res=racha.readLine();
    start = crearnodo_nuevo_final(int(a),int(b),float(res),start);  
    
  }
  racha.close();
  }
  catch (IOException e) {

    println("Error al leer el archivo");
    
  }
  }else{
  general.opcion=0;
  general.error=1;
}
  return(start);
}
