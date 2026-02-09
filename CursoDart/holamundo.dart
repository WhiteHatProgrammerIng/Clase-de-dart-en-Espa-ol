void main() {
  var mensaje = 'Hola, mundo!';
  print(mensaje);
  print('Hola $mensaje  desde Dart! '); //interpolacion de strings, crea variable e inyecta el nombre puesto, en este caso 'mensaje', es el simbolo $, lo que significa interpolacion
 //print('Hola ' + mensaje + ' desde Dart! '); otra forma de concatenar strings
 //print('Hola ${mensaje.toUpperCase()} desde Dart! '); //otra forma de interpolacion, en este caso se usa una funcion para convertir el mensaje a mayusculas
//print('El mensaje tiene ${mensaje.length} caracteres'); //otra forma de interpolacion, en este caso se usa una propiedad para obtener la longitud del mensaje
// se debe de usar con llaves {} cuando se usa una expresion mas compleja, como una funcion o una propiedad

  //Diferencias entre var, final, late final, const
  //var es para variables que pueden cambiar su valor durante la ejecucion del programa
 //si usamos final en lugar de var, la variable se queda como global y no se puede cambiar su valor
  //late final es para asignar el valor tarde durante el codigo, pero solo se puede asignar una vez
  //final late sirve para variables que se inicializan despues, pero no se pueden cambiar despues de la inicializacion, lo que optimizan el rendimiento
  // const es para variables que no cambian nunca, y su valor debe ser conocido en tiempo de compilacion, como una variable matematica pi pero es diferente de final, ya que 
  // final se puede asignar en tiempo de ejecucion, mientras que const debe ser conocido en tiempo de compilacion




}