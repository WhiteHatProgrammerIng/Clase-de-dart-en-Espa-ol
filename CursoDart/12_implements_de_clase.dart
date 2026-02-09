/*
Clases abstractas
Las podemos ver como un molde que sirve para crear otros moldes
Es crear un molde general que podremos modificar para crear otros diferentes moldes.
No se puede instanciar/inicializar por si misma, es decir no se puede crear un objeto.

*/

void main(){

 final windPlant = WindPLant(initialEnergy: 100);
 final nuclearPlant = NuclearPlant(energyleft: 1000);

    print('Wind : ${chargePhone(windPlant)}');
    /* aqui lo que esta haciendo es  llamar a la funcion chargePhone, que recibe un parametro de la clase padre Energuplant, pero como tenemos una clase hija con " energia disponible" que es la 
    clase Windplant, podemos usar los parametros desde la clase Hija, para poder cargar el telefono con energia de viento, para poder controlar la energia que le queda a la WIndPlant y no consumir la
    Energia de EnergyPLant, por lo que realmente en este caso seria como tener una planta de energia  general que tiene cierto limite de energia para cada tipo de energia.
    Por lo tanto si nuestro telefono solamente necesita energia de viento para cargar, en vez de consumir desde la planta de energia general, consumimos desde la planta de energia de viento
    y asi podemos controlar mejor el consumo de energia que tiene la planta de energia general y no consumir toda la disponible y va restando de 1 por 1  hasta llegar a menos del 10 % de la energia
    del viento disponible en la planta de energia de viento, que declaramos arriba como WindPLant(initialEnergy: 100), en la linea del codigo 11.
*/
    print('Wind : ${chargePhone(nuclearPlant)}');
    /*  
    Aqui haremos uso de implements, que debe de hacer uso de todos los parametros / objetos y funciones de la clase que implementa
    y darle su propio co

    */

      
}


double chargePhone( EnergyPlant plant){
    if (plant.energyleft < 10) {
      throw 'Not enough energy to charge the phone';


    }
    return plant.energyleft -1;

}

enum PLantType{
  wind,
  solar,
  hydro,
  nuclear
}

abstract class EnergyPlant{
  double energyleft;
  final PLantType type;

  EnergyPlant({
    required this.type, 
    required this.energyleft
    }); // Constructor de la clase abstracta, que requiere recibir un valor 

  void consumeEnergy(double amount){
    // throw UnimplementedError('consumeEnergy must be implemented by subclasses');

  }



}

 // Extends o implements
 /*  
 Extends: Es una herencia o legado, en este caso la clase WindPLant es una clase hija de la clase Padre EnergyPlant
 Es decir, la clase WindPLant hereda los objetos, variables y funciones de la clase EnergyPLant
 Es lo mismo que decir que la clase hija hereda las propiedades y comportamientos de la clase padre EnergyPlant.
 
  */
  class WindPLant extends EnergyPlant{
        // Se recomienda dejar el error para poder controlarlo mas adelante para poder definirlo.
    /* 
    ocupamos mandar a llamar el constructor de la clase padre, que seria EnergyPlant, para poder inicializar las variables de esta clase padre, que son type y energyleft.
    Es de uso mas General a comparacion del implements, ya que no es necesario implementar todas las funciones y objetos de la clase padre, sino que se pueden usar los objetos y funciones de la clase padre sin necesidad
    de implementarlos. 
    */

    WindPLant({required double initialEnergy})
    : super(energyleft: initialEnergy, type: PLantType.wind);


     @override
    void consumeEnergy(double amount){
      energyleft -= amount;
    }

  }


/*  
Implements: tiene que hacer override a todas las propiedades y comportamientos de la clase que implementa e implementarlos a su manera.
implements es mas especifico, cuando ocupa un elemento expecifico para funcionar

  */
  class NuclearPlant implements EnergyPlant{
      @override
      double energyleft;
      @override
    final PLantType type = PLantType.nuclear;

  NuclearPlant({required this.energyleft});

       @override
    void consumeEnergy(double amount){
      energyleft -= (amount * 0.5);
    }


  }

  /* 
  
  En este codigo lo que aprendi es a hacer uso de implements, que a comparacion del extends, si ocupo hacer uso de un constructor, no es necesario de la palabra super
  Si no que es posible hacer override a todas las propiedades de la clase abstracta y usar directamente el construcctor especifico que necesito
  Aprendi a tambien a hacer uso de abstract, que es un molde general que se puede usar sin necesidad de cambiar nada desde esa clase pero si desde una sub clase que use extends o implements
  pudiendo tener un mejor control de las propiedades e implementarlas a mi manera.
  



  */