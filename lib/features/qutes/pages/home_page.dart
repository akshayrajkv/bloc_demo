import 'package:bloc_demo/features/qutes/bloc/quate_bloc.dart';
import 'package:bloc_demo/features/qutes/widgets/custombutton.dart';
import 'package:bloc_demo/features/qutes/widgets/quate_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class QuateBlocBinder extends StatelessWidget {
  const QuateBlocBinder({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocProvider(create: (context) => QuateBloc(),
    child:const HomePage(),);
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Quate page'),
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<QuateBloc, QuateState>(
              builder: (context, state) {
                if (state is QuateInitial) {
                  return const Text('quate is waiting...');
                } else if (state is QuateLoadingState) {
                  return const CircularProgressIndicator(
                    color: Colors.purple,
                  );
                } else if (state is QuateLodedState) {
                  return QuateTile(quate: state.quote);
                } else if (state is QuateErrorState) {
                  return const Text("some thing went wrong");
                }
                return const Text("some thing whent wrong");
              },
            ),
            const SizedBox(
              height: 200,
            ),
            const Custombutton()
          ],
        ),
      ),
    );
  }
}
