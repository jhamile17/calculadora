import 'package:flutter/material.dart'; // el decimos a flutter que necesitamos botones, colores y texto
// BtnLight es el nombre de la clase para el boton de los numeros
// Al utilizar StatelessWidget, el boton no cambia, solo se ve bonito
class BtnLight extends StatelessWidget {
  final String numero; // muestra el numero en el boton
  final void Function(String) onClick;// funcion que se llama cuando se presiona el boton
  // le digo a flutter que este boton necesita un numero y una funcion onClick
  const BtnLight({
      super.key,
      required this.numero, 
      required this.onClick}
    );

  @override
  Widget build(BuildContext context) {// como dibujar el boton
    return Expanded(// con esto todos los botones tienen el mismo tamano
      child: Padding(
        padding: const EdgeInsets.all(6), // deja espacio entre los botones para que no esten pegados
        child: ElevatedButton(// boton que parezca real y no plano
          onPressed: () {
            onClick(numero);// avisa al main.dart que este boton fue presionado y le pasa el numero que tiene
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            padding: const EdgeInsets.all(16),// hace el boton mas grande y facil de presionar
            shape: RoundedRectangleBorder(
              
              borderRadius: BorderRadius.circular(10),// botones redondos 
            ),
      ),
      child: Text(
        numero, 
        style: TextStyle(
          fontSize: 26, 
          color: Colors.white,
          fontWeight: FontWeight.bold,
          ),
        ),
     ),
    ),
    );
  }
}
 class BtnDark extends StatelessWidget {
  final String signo;
  final void Function(String) onClick;

  const BtnDark({
    super.key,
    required this.signo,
    required this.onClick
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () {
            onClick(signo);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 168, 45, 117),
            padding: const EdgeInsets.all(22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
      ),
      child: Text(
        signo, 
        style: TextStyle(
          fontSize: 26, 
          color: Colors.white,
          fontWeight: FontWeight.bold,
          ),
        ),
     ),
    ),
    );
  }
 }