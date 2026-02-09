/* 
mixins en dart

Es como una biblioteca especializada para otras clases, se debe usar la palabra mixin para especificar que sera de ese tipo de clase a usarse multiple veces



*/

void main() { // Codigo principal
final flipper = Delfin();
flipper.nadar();
final batman = Murcielago();
batman.volar();
batman.caminar();

final patodonald = Pato();
patodonald.nadar();
patodonald.volar();
patodonald.caminar();

final garfield = Gato();
garfield.caminar();


final piolin = Tortola();
piolin.volar();


final pezvolador = PezVolador();
pezvolador.nadar();
pezvolador.volar();





}

abstract class Animal{ //Caracteristicas generales de los animales


}

abstract class Mamifero extends Animal{// caractereristicas propias de los mamiferos


}

abstract class Ave extends Animal{// caractereristicas propias de las aves
  
   
}

abstract class Pez extends Animal{// caractereristicas propias de los peces
  
   
}


mixin Volador{// Lo que puede hacer un animal que vuela
  void volar() => print('Estoy volando mama' );


}

mixin Caminante{ // Lo que puede hacer un animal que camina
    void caminar() => print('Estoy caminando papa' );

}

mixin Nadador{ //Lo que puede hacer un animal que nada
    void nadar() => print('Estoy nadando abuelo' );

}
// Mamiferos
class Delfin extends Mamifero with Nadador{ }
class Murcielago extends Mamifero with Volador, Caminante{ }
class Gato extends Mamifero with Caminante{ }


// Aves
class Tortola extends Ave with Volador, Caminante{ }
class Pato extends Ave with Nadador, Volador, Caminante{ }

// Peces
class Tiburon extends Pez with Nadador{ }
class PezVolador extends Pez with Nadador, Volador{ }






