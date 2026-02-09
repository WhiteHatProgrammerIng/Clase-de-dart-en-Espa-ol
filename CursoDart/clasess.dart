void main () {

final Hero Wolvering = new Hero('Logan','Regeneracion');// los parentesis es una invocacion de una funcion
print( Wolvering);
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

Hero(this.name,this.power); //Generalmente usaremos esta forma de crear un constructor, optimizada, rapida y mas facil de leer.

/*{
  this.name = pName;// Poner this es opcional, dart sabe cuando nos referimos a la variable de la clase, pero es recomendable ponerlo para evitar confuciones.
  this.power = pPower;
  Este es el constructor de la clase, es una funcion que se ejecuta al momento de crear un objeto, en este caso al crear un objeto de la clase Hero, se ejecuta el constructor y se asigan los valores (name y power)

}*/


}