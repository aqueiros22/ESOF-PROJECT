import 'package:flutter/material.dart';

class ContainerAll extends StatelessWidget {
  final Widget child;
  ContainerAll({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Image.asset('assets/logo.png'),
          this.child,
        ],
      ),
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}