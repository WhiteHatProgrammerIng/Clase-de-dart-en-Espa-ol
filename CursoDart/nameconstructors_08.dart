/*Forma de crear instancias:
  Una forma de crear instancias con diferentes tipos de argumentos.

  */

void main (){
    final Map<String, dynamic> rawJson = {// Este es un mapa, una estructura de datos que se utiliza para almacenar datos en formato clave-valor. algo asi como un diccionario en python o un objeto en java
      'name': 'Spiderman',
      'power': 'trepar paredes',
      'isAlive': true
    };

final ironman = Hero.fromJson(rawJson); 
  /* //Con esto estamos creando una instancia de la clase hero a partir de un mapa
   Lo que hicimos, fue crear al Heroe llamado final ironman que seria igual a la clase "Hero" y con el . estamos accediendo a 
   una propiedad o metodo de esta misma, la cual le pusimos Hero.fromJson.

  */


  /* final ironman = Hero(
      isAlive: rawJason['isAlive'] ?? false,// con ?? evaluamos si es nulo, si no es nulo que tome el valor de rawJason['isAlive'].
      name: rawJason['name'] ?? 'Sin nombre',
      power: rawJason['power'] ?? 'Sin poder'
    );/ de esta manera podemos acceder a los valores del mapa y asignarlos a las propiedades de la clase HEro sin necesidad de crear un constructor que
       /un mapa se puede construir en una clase, pero es mas facil crear un constructor que reciba un mapa y asigne los valores a las propiedades de la clase.
 
*/
/* 
final ironman = Hero(
      isAlive: false,
      name: 'Tony Stark',
      power: 'Inteligencia y dinero'
    );

*/
    

    print(ironman);


  }
 class Hero{// Clase Hero en donde contiene un partes " de un cuerpo humano" con diferentes constructores o objetos o funciones que se usaran para crear instancias o variables.
   String name;// aqui se declaran las variables a usar en el void main, son propias de la clase Hero,
    String power;
    bool isAlive;

    Hero({
      required this.name,
      required this.power,
      required this.isAlive
    });


Hero.fromJson(Map <String, dynamic> json)// constructor de la manera facil que recibe el map " final Map<String, dynamic> rawJason" y asigna los valores a las propiedades de la clase Hero.
                                  // Tratar de que cada vez que recibamos algo de tipo json, verificar que no tenga una posibilidad de Nulls, una cosa diferente que no este en el mapa.
  : name = json['name'] ?? 'Sin nombre',
    power = json['power'] ?? 'Sin poder',
    isAlive = json['isAlive'] ?? 'Sin informacion o no se sabe si esta vivo o no';


  @override
  String toString(){
    return 'Hero: $name, Power: $power, isAlive: ${isAlive ? 'Si' : 'No'}';
  }
}