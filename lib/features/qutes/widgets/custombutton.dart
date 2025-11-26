import 'package:bloc_demo/features/qutes/bloc/quate_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Custombutton extends StatelessWidget {
  const Custombutton({super.key});

  @override
  Widget build(BuildContext context) {
    return  InkResponse(
              onTap: () {
                BlocProvider.of<QuateBloc>(context).add(QuateRequestEvent());
              },
              child: Material(
                elevation: 20,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.purple,
                  ),
                  child: const Text(
                    'Genarate',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            );
  }
}