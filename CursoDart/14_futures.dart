/* 
Future
Un Future representa principalmente el resultado de
una operación asíncrona. Es una promesa de que
pronto tendrás un valor. La promesa puede fallar y hay
que manejar la excepción. Los futures son un acuerdo
de que en el futuro tendrás un valor para ser usado. 

Codigo sin optimizar


*/

void main(){

  /* 
    Dat sabe que hay trabajo asincrono, pero no sabe cuanto tiempo va a tardar.
    El programa no se detiene, sigue ejecutando el codigo, y cuando el future se resuelve, se ejecuta el callback que se le asigno al then.
  
  */
print('Inicio del programa');
  httpGet('http://programadeprueba.com').then(
    
    (value) => print(value)
    
    ).catchError(
      (err) {
    print('Error: $err');
  }
);



print('fin del programa');
  

}

Future<String> httpGet( /*constant*/ String url){ // Nos promete un String en el futuro
    return Future.delayed(Duration(seconds: 1), () {
      throw 'Error en la peticion http, no se pudo conectar con el servidor';




    });
}

