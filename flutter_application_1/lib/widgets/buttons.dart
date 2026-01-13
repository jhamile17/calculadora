import 'package:flutter/material.dart';

class BtnLight extends StatelessWidget {
  final String numero;
  final void Function(String) onClick;
  const BtnLight({super.key, required this.numero, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        onPressed: () {
          print("click $numero");
          onClick(numero);
        },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            const Color.fromARGB(255, 245, 6, 185),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.all(16),
          ),
        ),
        child: Text(
          numero,
          style: const TextStyle(
            fontSize: 24,
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
      ),
    );
  }
}

class BtnDark extends StatelessWidget {
  final String signo;
  final void Function(String) onClick;
  const BtnDark({super.key, required this.signo, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        onPressed: () {
          print("click $signo");
          onClick(signo);
        },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            const Color.fromARGB(255, 95, 36, 204),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.all(16),
          ),
        ),
        child: Text(
          signo,
          style: const TextStyle(
            fontSize: 24,
            color: Color.fromARGB(255, 13, 13, 14),
          ),
        ),
      ),
    );
  }
}
