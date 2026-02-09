/*
Clases abstractas
Las podemos ver como un molde que sirve para crear otros moldes
Es crear un molde general que podremos modificar para crear otros diferentes moldes.
No se puede instanciar/inicializar por si misma, es decir no se puede crear un objeto.

*/

void main(){

// final windPlant = EnergyPlant();

}

enum PLantType{
  wind,
  solar,
  hydro
}

abstract class EnergyPlant{
  double energyleft;
  PLantType type;

  EnergyPlant({
    required this.type, 
    required this.energyleft
    }); // Constructor de la clase abstracta, que requiere recibir un valor de enum PLantType para inicializar la variable type.

  void consumeEnergy(double amount);
}