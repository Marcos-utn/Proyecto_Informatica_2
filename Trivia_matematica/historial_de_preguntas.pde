import java.io.*;
void historico_preguntas(){// guarda cada pregunta hecha en un archivo
  
try {

    FileWriter historico = new FileWriter(
      sketchPath(nombrehistorial), true
    );
    
    
    historico.write(str(general.a));
    if(general.seccion==2){
      
     historico.write("+");
    }
    if(general.seccion==1){
     
     historico.write("-");
    }
    
     historico.write(str(general.b));
    historico.write("=");
     historico.write(str(general.res));
    historico.write("\n");
    
    
    
    
    historico.close();

  } catch (IOException e) {

    println("Error al escribir");

  }
  general.estado=2;
}
void mostrar_historico(){
   BufferedReader historico;
  
  
  
  
  String temporal;
  int fila=0,recibi,repeticion;
  historico = createReader(nombrehistorial);
  
  
  
  recibi=recibimiento();
    
    
      
  if(recibi==1){
      general.opcion=0;
      pagina_historial=0;
    }  
  
  if(recibi==2){
    fila=0;
    pagina_historial=pagina_historial+10;
    }
    if(recibi==3&&pagina_historial>=10){
    fila=0;
    pagina_historial=pagina_historial-10;
    }
    
    
  
  try{
    for(repeticion=0;repeticion<pagina_historial;repeticion++){
      temporal=historico.readLine();
      
    }
    
    while ((temporal=historico.readLine())!=null&&fila<10){
      
    text(temporal,20,60+(40*fila));
    fila=fila+1;
    
  }
  text("1-volver",450,60);
  text("2-siguientes pagina",450,110);
  text("3-anterior pagina",450,160);
  text((pagina_historial/10)+1,900,420);
  fila=10;
  historico.close();
  }
  catch (IOException e) {
  
    println("Error al leer el archivo");

  }
  
}
