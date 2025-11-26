import 'package:bloc_demo/features/counter/bloc/bloc/counterbloc_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBlocBinder extends StatelessWidget {
  const CounterBlocBinder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterblocBloc(),
      child: const CounterPage(),
    );
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter page'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
            Center(
            child: BlocBuilder<CounterblocBloc, CounterblocState>(
              builder: (context, state) {
                    final value = (state as CounterState).counterValue;
                return Text(
                  value.toString(),
                  style:const TextStyle(fontSize: 70, fontWeight: FontWeight.bold),
                );
              },
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  BlocProvider.of<CounterblocBloc>(context).add(CounterDecrementEvent());
                },
                style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.blue)),
                child: const Text(
                  '-',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
              const SizedBox(
                width: 60,
              ),
              ElevatedButton(
                  onPressed: () {
                    BlocProvider.of<CounterblocBloc>(context).add(CounterIncrementEvent());
                    //to do
                  },
                  style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.blue)),
                  child: const Text('+',
                      style: TextStyle(fontSize: 20, color: Colors.white)))
            ],
          )
        ],
      ),
    );
  }
}
