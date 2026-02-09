void main(){// el void main tambien se puede ver mucho con el lenguaje c/c++, es la funcion principal donde se ejecuta el programa
//tuvimos que cambiar a Map<String, dynamic> por que los valores dentro de nuestro mapa u objeto llamado pokemon, son diferentes tipos de datos
//es decir Map para declarar que es un mapa
//<string> para declarar que las llaves o datos de acceso son cadenas de caracteres o palabras largas
//<dynamic> para declarar que los valores pueden ser de cualquier tipo de dato, ya sea int,bool,mas strings, listas, u otros objetos en caso de que se ponga otro mapa dentro del mapa, en este caso como si hubisese
// otro mapa dentro de 'sprites'
//Para poder usar un mapa dentro de otro mapa, es necesario declarar el tipo de dato a usar, en este caso, al poner
//Final: le estamos diciendo que no se pueden cambiar los valores dentro de este mismo durante la ejecucion del programa, es decir si ponemos algo que nos pida un nuevo valor para algo dentro del mapa, no se podra cambiar
//<String> : para declarar que contiene un conjunto de cadenas de caracteres como otros mapas o ' ' cadenas de caracteres dentro de comillas simples
//<dynamic> : Para generalizar que los valores dentro del mapa, pueden ser otros mapas con mas Strings y dynamics, en caso de ser necesario, ya es mas facil para poder acceder a otros valores dentro del mapa de 'sprites'
final Map<String, dynamic> pokemon ={// es como se hace una funcion map en otros lenguajes de programacion, en python se llaman diccionarios, pero es diferente de una funcion, ya que una funcion
//es un bloque de codigo que se ejecuta cuando se llama, mientras que un map es una estructura de datos que almacena pares clave-valor
'InfoPokemon' : {
'name' : 'Ditto',
'hp' : 100,
'itsAlive' : true,
'abilities' : <String>['Impostor']

}
,

'sprites': <int, String>{// tambien se puede hacer un map dentro de otro map, u en este caso, un String se puede volver un map simplem,ente poniendo llaves {}
    1: 'ditto/front.png',// el .png es la extension de un archivo de imagen, en este caso es una imagen en formato png
    2: 'ditto/back.png',
}

};


print(pokemon);//Esta linea de comando imprime el mapa y lo que contiene
// se usa generamente '' dentro del parentesis, para poder usar cadenas de caracteres o strigs, en este caso se accede por orden, 'name' es  el valor especifico que buscamos
//seguido de : que es solamente para diferir que es que, ${ } es para poder usar el mapa en especifico y lo que este dentro de [] es para acceder a dico valor que buscabamos
print('Name: ${pokemon['InfoPokemon']['name']}');
print('itsAlive: ${pokemon['InfoPokemon']['itsAlive']}');
print('abilities: ${pokemon['InfoPokemon']['abilities']}');
//print('Sprites: ${pokemon['sprites']}');// este como tambien es un mapa, se imprime entre {} esperando la extension para la imagen, en este caso con formato png
print('Front sprite: ${ pokemon['sprites'][1]}');//Para poder acceder a los valores de 'sprites'
                                                 //fue necesario declarar que tipo de mapa seria pokemon, ya que de otra manera no es posible acceder a los valores que contiene 'sprites'
                                                 // Dart lo detectaba atumaticamente como Objeto y este mismo no cuenta un operador de indexado de tipo[], es decir olvido que hay dentro del mapa nuevo dentro de 'sprites'
print('Back sprite: ${ pokemon['sprites'][2]}');

}