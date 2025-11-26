import 'package:bloc_demo/features/counter/pages/counter_page.dart';
import 'package:bloc_demo/features/navigation/bloc/navigation_bloc.dart';
import 'package:bloc_demo/features/note/pages/note_page.dart';
import 'package:bloc_demo/features/qutes/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavigationPageWrapper extends StatelessWidget {
  const NavigationPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavigationBloc(),
      child: const NavigationPage(),
    );
  }
}

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const QuateBlocBinder(),
      const CounterBlocBinder(),
      const NoteWrapperPage()
    ];
    return Scaffold(
      body: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return pages[state.index];
        },
      ),
      bottomNavigationBar: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return BottomNavigationBar(
              currentIndex: state.index,
              onTap: (value) {
                context
                    .read<NavigationBloc>()
                    .add(ChangeTabEvent(index: value));
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Quate'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.lock_clock), label: 'Counter'),
                BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Note'),
              ]);
        },
      ),
    );
  }
}
