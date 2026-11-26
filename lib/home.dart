import 'package:blocc/cubit/counter_cubit.dart';
import 'package:blocc/cubit/counter_state.dart';
import 'package:blocc/widget/home_com.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    print("========== buildd");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("Bloc course"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Buttoncounter(
                  onPressed: () {
                   context.read<CounterCubit>().increment(CounterType.a);
                  },
                  icon: Icons.add,
                ),
                BlocBuilder<CounterCubit, CounterState>(
                  builder: (context, state) {
                    print("gggggggggg");
                    if (state is IcnrementCounter) {
                      return Textcounter(
                        counter: state.counterA,
                        color: Colors.blue,
                      );
                    } else if (state is DecrementCounter) {
                      return Textcounter(
                        counter: state.counterA,
                        color: Colors.green,
                      );
                    } else {
                      return Textcounter(counter: state.counterA);
                    }
                  },
                ),
                Buttoncounter(
                  onPressed: () {
                    context.read<CounterCubit>().decrement(CounterType.a);
                  },
                  icon: Icons.remove,
                ),
              ],
            ),
            MaterialButton(
              onPressed: () {
                print(counter);
              },
              child: Text("show value counter"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Buttoncounter(
                  onPressed: () {
                 context.read<CounterCubit>().increment(CounterType.b);
                  },
                  icon: Icons.add,
                ),
                BlocBuilder<CounterCubit, CounterState>(
                  builder: (context, state) {
                    if (state is IcnrementCounter) {
                      return Textcounter(
                        counter: state.counterB,
                        color: const Color.fromARGB(255, 163, 65, 117),
                      );
                    } else if (state is DecrementCounter) {
                      return Textcounter(
                        counter: state.counterB,
                        color: Colors.green,
                      );
                    } else {
                      return Textcounter(counter: state.counterB);
                    }
                  },
                ),
                Buttoncounter(
                  onPressed: () {
                  context.read<CounterCubit>().decrement(CounterType.b);
                  },
                  icon: Icons.remove,
                ),
              ],
            ),
            MaterialButton(
              onPressed: () {
                print(counter);
              },
              child: Text("show value counter"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Buttoncounter(
                  onPressed: () {
                context.read<CounterCubit>().increment(CounterType.c);
                  },
                  icon: Icons.add,
                ),
                BlocBuilder<CounterCubit, CounterState>(
                  builder: (context, state) {
                    if (state is IcnrementCounter) {
                      return Textcounter(
                        counter: state.counterC,
                        color: const Color.fromARGB(255, 202, 120, 208),
                      );
                    } else if (state is DecrementCounter) {
                      return Textcounter(
                        counter: state.counterC,
                        color: const Color.fromARGB(255, 119, 88, 58),
                      );
                    } else {
                      return Textcounter(counter: state.counterC);
                    }
                  },
                ),
                Buttoncounter(
                  onPressed: () {
                    context.read<CounterCubit>().decrement(CounterType.c);
                  },
                  icon: Icons.remove,
                ),
              ],
            ),
            MaterialButton(
              onPressed: () {
                print(counter);
              },
              child: Text("show value counterc"),
            ),
          ],
        ),
      ),
    );
  }
}
