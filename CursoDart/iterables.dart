void main(){
final numbers = [1,2,3,4,5,5,5,6,7,8,9,9,10 ];

print('list original : $numbers');
print('List original : ${numbers.length}');
// Asi como muchos Lenguajes, existen maneras de acceder a funciones propias, en darte al poner ${seguido del nombre de la variable + . + la funcion}
// el amperson sirve para inyectar valores de variables directamente dentro de un texto sin tener que estar cortando y pegando el signo
// es buscar la direccion de memoria donde se almacena y lo manda a llamar
// al usar $ seguido de {}, es para usar alguna propiedad del nombre de la variable, clase,mapa u otro tipo de dato que contenga varias funciones
print('Index 0: ${numbers[0]}'); // Muestra lo que hay en la casilla 0 de la lista
print(' Index 0 de manera mas facil con first : ${numbers.first}');// hay una funcion que hace el proceso de ${numbers[0]} y se guarda como first, entonces para usarlo 
// se pone con la sintaxis para llamar funciones en dart, diferente de python que es nombre_de_variable.funcion()
print('Index ultimo con last : ${numbers.last}');// de la misma manera pero para mno poner ${numbers[13]} que es la ultima casilla, aqui como sabemos la cantidad no hay problema
//pero para listas en donde tenemos n cantidad de elementos introducidos por el usuario, no vamos a contar una por una, si no que 
print('Reversed : ${numbers.reversed}'); // asi como muchos, el ultimo elemento se vuelve el primero  y el primero se vuelve el ultimo
// lo que estamos haciendo son las propiedades, operaciones y cosas que se pueden hacer con listas, generalmente es lo mismo para la mayoria de los lenguajes de programacion

final reversedNumber = numbers.reversed;// se convierte en iterable, ya que se encuentra con datos ordenados. ya que lo muestra en () y no en []
print('Iterable : ${reversedNumber}');
print('Lista de nuevo con toList: ${reversedNumber.toList()}');// con toList, se recuperan los [] y podemos usar propiedades de listas y no de iterables como antes
print('Lista de nuevo con toList: ${reversedNumber.toSet()}');// pasan a tener {}, ademas los elementos repetidos se eliminan, ya que toSet() no permite elementos repetidos 
                                                              // es un listado de elementos pero sin repetidos
                                                              // se puede pasar de lista a toSet() para eliminar elementos repeidos  y luego volverlos a pasar a lista con toList()
print('Lista original con repetidos para pasar a toSet y a toList: ${numbers.toSet().toList()}');// se eliminan repetidos y se vuelve a lista.

final numbersGreaterThan5 = numbers.where((int num){
  return num > 5; // si encuentra numeros arriba de 5, regresa un true, si no, regresa un false.


});
print('>5 : $numbersGreaterThan5'); // se muestra como iterable, ya que es un listado de datos ordenados, pero no es una lista completamente, por lo que no tiene
                                    // las propiedades de una lista, pero se le permite usar toList() para convertirlo en una lista y usar sus propiedades.
print('>5 con toSet() para eliminar repetidos: ${numbersGreaterThan5.toSet()}'); // muestra los numeros mayores a y pero sin repetir.





}