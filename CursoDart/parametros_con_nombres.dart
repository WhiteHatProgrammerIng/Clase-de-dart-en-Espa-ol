void main (){// con void no retorna nada.

//funciones y parametros
print(greetEveryone());// imprime desde una funcion normal, procurar declarar que tipo de funcion es y no dejarla dynamic, que viene por default.
print(saludoatodos()); // imprime desde funcion flecha

print('Suma : ${addTwoNumbers(10, 5)}');//para acceder a la funcion es necesario usar la inyeccion de cadenas o concatenacion de Strings "${nombredelafuncion} " para poder usarla, no es como en python
                                        // que es solamente poner funcion(parametro a,parametro b), aqui es necesario para poder ver en donde esta guardada dicha funcion
print(greetPerson(name:'Francisco'));// de esta manera el mesage si no se pone, inicializa como Hola, 
print(greetPerson(name: 'Franciscos', message: 'Hi,')); // al poner de esta manera se muestra que era el opcional.




}

//Dart tambien tiene las funciones de flecha
String greetEveryone(){
  return 'Hello everyone';
}

String saludoatodos() => 'Hola a todos';// Funciones de flecha solamente son de una linea, no se pueden poner entre {}
int addTwoNumbers(a,b){// Al dejarlo asi, son obligatorios y posicionales, es decir, que si queremos usar la funcion, debemos ponerlo en el orden correcto como en la funcion.
  return a + b;
}

int addTwoNuberslamdaOptional(int a,[int? b]) { //tambien se puede poner como (int a,[int b=0]) para dejarle claro que b es opcional y dejarlo en 0
  return a + (b ?? 0); // el operador ?? lo usamos para poner valores o cosas opcionales, las cuales desconocemos su valor pero debe ser diferente de null o 0
                      // entonces si b es null, automaticamente se le asigna el valor de 0 y si el valor de b es diferente a null, se le asigna dicho valor a b

}

String greetPerson({required String name, String message = 'Hola,'}){// en ves de poner los parametros como (name,message), se puede poner con {} es decir ({name, message})
                  //De esta manenea se hacen opcionales, el requiered es para obligar a la persona que use la funcion a poner forzosamente el parametro name
                  //
return '$message Francisco';

}





