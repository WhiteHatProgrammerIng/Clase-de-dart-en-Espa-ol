void main () {

final Hero Wolvering = new Hero( name: 'Logan', power : 'Regeneracion');// los parentesis es una invocacion de una funcion
print( Wolvering);
/* 
 al poner print(Wolvering) se usa automaticamente el metodo toString(), que es, convertir el objeto dentro pero en una cadena de texto, aunque lo hace por si solo
 a esto se le conoce como override, que es sobrescribir un metodo,que es un metodo que ya viene en la mayoria de las funciones de dart.
 tambien se puede hacer en propiedades de la clase
*/
print( Wolvering.name);
print( Wolvering.power);

}

class Hero{// al crear una clase se le llama un objeto y al crear un objeto se le llama una instancia, la momento de crear una variable se necesita inicializar con un valor.
          // en este caso necesitamos asignarle un valor a las variables name y power.
  String name;
  String power;

/* Hero(String pName, String pPower)  Esta es la inicializacion controlada desde un punto de vista.
: name = pName,
  power = pPower;
  */
/* Esta es otra manera de crear  un constructor visto desde otros lenguajes de programacion.
*/

Hero({
    required this.name,
    this.power = 'Sin poder'
      // required this.name 
      //con esta forma le pedimos explicitamente que se le de un valor y sin el requires no es necesario.

      }); //Generalmente usaremos esta forma de crear un constructor, optimizada, rapida y mas facil de leer.

/*{
  this.name = pName;// Poner this es opcional, dart sabe cuando nos referimos a la variable de la clase, pero es recomendable ponerlo para evitar confuciones.
  this.power = pPower;
  Este es el constructor de la clase, es una funcion que se ejecuta al momento de crear un objeto, en este caso al crear un objeto de la clase Hero, se ejecuta el constructor y se asigan los valores (name y power)

}*/
@override // Usar @override esto es una buena practica para nosotros saber que estamos sobrescibiendo un metodo nativo y ayuda a otros programadores a entender 
          // que estamos haciendo una sobreescritura de este mismo, siempre adentro de la Clase que hemos creado
 String toString(){
  return 'Hola $name - $power'; // con esto sobrescribimos el metodo por defecto de dart que mostraba "Instance of Hero 'logan'" y ahora mostrara Hola Mundo.
        // 


 }

}