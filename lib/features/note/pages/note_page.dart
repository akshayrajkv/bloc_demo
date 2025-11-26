import 'package:bloc_demo/features/note/bloc/note_bloc.dart';
import 'package:bloc_demo/features/note/widget/big_button.dart';
import 'package:bloc_demo/features/note/widget/note_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NoteWrapperPage extends StatelessWidget {
  const NoteWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NoteBloc(),
      child: const NotePage(),
    );
  }
}

class NotePage extends StatelessWidget {
  const NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Note Page'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: BlocBuilder<NoteBloc, NoteState>(
              builder: (context, state) {
                if (state is NoteInitial) {
                  return const Text('Your note is going to load hear');
                } else if (state is NoteLoadingState) {
                return const CircularProgressIndicator(color:Colors.purple,);
                } else if (state is NoteLodedState) {
                  return NoteTile(
                    note: state.note,
                  );
                }
                return const Text("some thing whent wrong");
              },
            ),
          ),
          const SizedBox(height: 20,),
          const BigButton(),
        ],
      ),
    );
  }
}
