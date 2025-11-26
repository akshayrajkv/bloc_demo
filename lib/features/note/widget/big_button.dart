import 'package:bloc_demo/features/note/bloc/note_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BigButton extends StatelessWidget {
  const BigButton({super.key});

  @override
  Widget build(BuildContext context) {
    return    Material(
              elevation: 20,
              borderRadius: BorderRadius.circular(20),
              child: InkResponse(
                onTap: (){
                  BlocProvider.of<NoteBloc>(context).add(GenerateNoteEvent());
                },
                child: Container(
                  padding:const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15
                  ),
                  decoration: BoxDecoration(
                      color: Colors.teal, borderRadius: BorderRadius.circular(20)),
                  child: const Text('Generate'),
                ),
              ),
            );
  }
}