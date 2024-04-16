import 'package:flutter/material.dart';

class ContainerAll extends StatelessWidget {
  final Widget child;
  ContainerAll({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 200, // Define a largura desejada
        height: 200, // Define a altura desejada
        margin: const EdgeInsets.all(15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'lib/assets/Logo.png',
              width: 100, // Define a largura da imagem
              height: 100, // Define a altura da imagem
            ),
            this.child,
          ],
        ),
      ),
    );
  }
}