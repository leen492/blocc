import 'package:blocc/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Buttoncounter extends StatelessWidget {
  final void Function()? onPressed;
  final IconData icon;

  const Buttoncounter({super.key, required this.onPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressed, icon: Icon(icon,size: 40,));
  }
}



class Textcounter extends StatelessWidget {
  final int counter;
  final Color color;
  const Textcounter({
    super.key,
    required this.counter,
    this.color = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Text("${counter}", style: TextStyle(fontSize: 50, color: color));
  }
}
