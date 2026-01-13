import 'package:flutter/material.dart';//trae colores,pantallas y botones
import 'package:flutter_application_1/widgets/buttons.dart';//importa los botones que se encuentra en el archivo buttons.dart

void main() { // el main es como el boton de encendido de la aplicacion
  runApp(const MyApp()); //runApp es una funcion que toma un widget y lo muestra en la pantalla del dispositivo. En este caso, estamos pasando una instancia de MyApp como el widget principal de la aplicacion.
}
// myApp es la clase principal de la aplicacion que extiende StatelessWidget, lo que significa que no tiene estado propio y se construye a partir de las propiedades que se le pasan.
//StalessWidget no cambia su apariencia ni comportamiento una vez que se ha construido.
class MyApp extends StatelessWidget { 
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // el nombre de la aplicacion es Lopez calculadora
    return MaterialApp( 
      title: 'Lopez Calculadora',
    // aqui se elige los colores principales de la aplicacion
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // la pantalla principal de la aplicacion es Calculadora
      home: const MyHomePage(title: 'Mi Calculadora'),
    );
  }
}
// esta pantalla si cambia su estado
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;// se guarda el titulo de la pantalla como calculadora
  @override
  State<MyHomePage> createState() => _MyHomePageState();//flutter crea una memoria para esta pantalla
}
// aqui se guardan numeros y cosas que cambian en la pantalla
class _MyHomePageState extends State<MyHomePage> {
  String display = "0";
  double primerNumero = 0;
  String operacion = "";
  void limpiarPantalla() {// funcion que limpia la pantalla
    setState(() {
      display = "0";
    });
  }
   void presionarSuma() {// funcion que se llama cuando se presiona el boton de sumar
    setState(() {
      primerNumero = double.parse (display);
      display = "0";
      operacion = "+";
    });
  }
 void presionarIgual() {// funcion que se llama cuando se presiona el boton de igual
    setState(() {
      double segundoNumero = double.parse(display);
      if (operacion == "+") {
        display = (primerNumero + segundoNumero).toString();
      } else if (operacion == "-") {
        display = (primerNumero - segundoNumero).toString();
      } else if (operacion == "x") {
        display = (primerNumero * segundoNumero).toString();
      } else if (operacion == "/") {
        if (segundoNumero == 0) {
          display = "Error";
        }else {
        display = (primerNumero / segundoNumero).toString();
      }
      }
    });
  }
  void presionarResta( ) {// funcion que se llama cuando se presiona el boton de restar
    setState(() {
      primerNumero = double.parse (display);
      display = "0";
      operacion = "-";
    });
  }
  void presionarMultiplicacion() {// funcion que se llama cuando se presiona el boton de multiplicar
    setState(() {
      primerNumero = double.parse (display);
      display = "0";
      operacion = "x";
    });
  }
  void presionarDivision() {// funcion que se llama cuando se presiona el boton de dividir
    setState(() {
      primerNumero = double.parse (display);
      display = "0";
      operacion = "/";
    });
  }
  // ignore: non_constant_identifier_names
 void presionarBotonNumero(String numero) {// funcion que se llama cuando se presiona un numero
      setState(() {// le dice a flutter que algo cambio y que debe actualizar la pantalla
        if (display == "0") {// borra el 0 y escribe el numero presionado
          display = numero;
        } else {
          display += numero;// si hay un numero, agrega el otro al lado
        }
      });// muestra el numero en la pantalla
  }

 
  @override
  Widget build(BuildContext context) {
    return Scaffold( // scaffold es la estructura basica de la pantalla
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Column( // el cuerpo de la pantalla esta centrado
        children: [ //todo va uno debajo del otro
        //Pantalla donde se muestran los numeros
        Container(// es una caja para la pantalla de la calculadora
          width: double.infinity, // la caja ocupa todo el ancho disponible
          padding: const EdgeInsets.all(24),// espacio dentro de la caja
          alignment: Alignment.centerRight, // el texto se alinea a la derecha
          child: Text(
            display,// muestra el numero en la pantalla
            style: TextStyle(
              fontSize: 48, 
              color:Colors.black,
              fontWeight: FontWeight.bold,
              ),
          ),
        ),
        Row(children:[
            BtnLight( numero: "7", onClick: presionarBotonNumero),// boton claro
            // cada vez que se presiona el boton, se imprime en la consola el numero presionado
            BtnLight(numero: "8",onClick: presionarBotonNumero),
            BtnLight(numero: "9",onClick: presionarBotonNumero),
            BtnDark(signo: "x",onClick: (v) { presionarMultiplicacion();}),// boton oscuro
        ]),
       Row(children: [
            BtnLight(numero: "4", onClick: presionarBotonNumero),
            BtnLight(numero: "5", onClick: presionarBotonNumero),
            BtnLight(numero: "6", onClick: presionarBotonNumero),
            BtnDark(signo: "/", onClick: (v) {presionarDivision();}),
        ]),
       Row(children: [
            BtnLight(numero: "1", onClick: presionarBotonNumero),
            BtnLight(numero: "2", onClick: presionarBotonNumero),
            BtnLight(numero: "3", onClick: presionarBotonNumero),
            BtnDark(signo: "+", onClick: (v) {presionarSuma();}),
        ]),
        Row(children: [
            BtnDark(signo: "C", onClick: (v) {limpiarPantalla();}),
            BtnLight(numero: "0", onClick: presionarBotonNumero),
            BtnDark(signo: "=", onClick: (v) {presionarIgual();}),
            BtnDark(signo: "-", onClick: (v) {presionarResta();}),
        ]),
  ],
),    

      
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
