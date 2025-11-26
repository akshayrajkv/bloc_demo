import 'package:flutter/material.dart';

class NoteTile extends StatelessWidget {
 final  String note;
  const NoteTile({super.key,required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        note,
      ),
    );
  }
}
