import 'package:flutter/material.dart';

class QuateTile extends StatelessWidget {
  final String quate;
  const QuateTile({super.key, required this.quate});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 29,
      borderRadius: const BorderRadius.all(Radius.circular(15)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: const BoxDecoration(
            color: Color.fromARGB(255, 60, 150, 106),
            borderRadius: BorderRadius.all(Radius.circular(15))),
        child: Text(quate),
      ),
    );
  }
}
