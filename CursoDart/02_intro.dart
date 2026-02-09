void main() {
  final String pokemon = 'dito';
  final int hp = 100;
  final bool isAlive = true;
  final List<String> abilities = ['Impostor']; //<String> es para declarar que es un listdo de strings
  final sprites = <String>['ditto/front.png', 'ditto/back.png']; //otra forma de declarar una lista, usando la inferencia de tipos
  // especifican el tipo de dato que va a almacenar la variable
  //final list<String> abilities = ['Impostor']; es para declarar que es tambien para declarar que es un listado de strings
  // bool? isAlive, es para declarar un valor que puede tener 3 estados, true, false o null
//Dynamic type, es un tipo de dato que puede cambiar durante la ejecucion del programa, se usa solamente cuando no se sabe el tipo de dato que se va a almacenar
//puede ser cualquier tipo de dato, por defecto es nullo, acepta cualquier tipo de dato
dynamic errorMessage = 'Hola'; // puede ser cualquier tipo de dato, a lo mejor la siguiente vez, puede ser un int o float
//al ser una variable que puede cambiar mientras se ejecuta el programa, no es recomendable usar dynamic, ya que puede generar errores en tiempo de ejecucion, es decir equivocarse
//al momento de usar la variable, ya que no se sabe que tipo de dato tiene en ese momento

//Imprimir multiples variables en un solo print

  print(""" 
  $pokemon
  $hp
  $isAlive
  $abilities
  $sprites
  $errorMessage
  """);

}