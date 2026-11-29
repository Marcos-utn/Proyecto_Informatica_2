int recibimiento() {//recibe el valor enviado por el arduino
    int valor=0;
  String dato = puerto.readStringUntil('\n');

  if (dato != null) {
  
    dato = trim(dato);

    valor = int(dato);

   background(255); 
  }
  
  return(valor);
}
void envio(int valor){//envia el estado actual del programa
  
  
  
 if(valor != ultimoenviado) {

    puerto.write(valor);
    ultimoenviado = valor;

  }
  
  
  
}
