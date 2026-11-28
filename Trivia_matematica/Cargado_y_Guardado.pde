void guardar(int etapa,historial start){
  
  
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
historial cargar(){
  
  BufferedReader racha;
  
  historial start=null;
  
  
  String a,b,res;
  
  racha = createReader(nombreracha);
  try{ 
    general.etapa=int(racha.readLine());
    while ((a=racha.readLine())!=null){
      
      b=racha.readLine();
       res=racha.readLine();
    start = crearnodo_nuevo_inicio(int(a),int(b),float(res),start);  
    
  }
  racha.close();
  }
  catch (IOException e) {

    println("Error al leer el archivo");

  }
  
  
  return(start);
}
