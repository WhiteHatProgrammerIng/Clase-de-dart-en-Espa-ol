void main (){
 final mySquare = Square(side: 10);

print('Area: ${mySquare.area }' );

// mySquare.side = 5;// se puede controlar con setters y getters.


}
class Square{
  double _side; // side * side = area


  Square({required double side})//Este es un constructor que requiere recibir un valor escrito desde dentro de la funcion en los parabletros (side: 10).
  : assert(side > 0, 'Side must be greater than 0'),
  /*
  Las aserciones son una forma de verificar que ciertas condiciones se cumplan durante la ejecucion de un programa.
  en este caso, se esta verificando que el valor de side sea mayor a 0
  Es como crear excepciones perzonalizadas
  
   */
    _side = side; 

  double calculateArea(){
    return _side * _side;
  }

  double get area =>_side * _side;//Con el get, podemos hacer uso de esta variable privada dentro de la clase square, para usarla sin necesidad de llamar a la funcion publica calculateArea.
  



  set side(double value){// El set  es propio para variales privadas o protegidas, es decir, que no se pueden acceder desde afuera de la clase, pero con el set podemos controlar el valor que se le asigna
                        // a esta variable privada dentro de la clase Square.
    print('Seteando el nuevo valor del lado: $value');
   if(value <= 0) throw 'Value must be > 0';
    _side = value;

}
}