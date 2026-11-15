int recibimiento() {
    int valor=0;
  String dato = puerto.readStringUntil('\n');

  if (dato != null) {
  
    dato = trim(dato);

    valor = int(dato);

   background(255); 
  }
  
  return(valor);
}
