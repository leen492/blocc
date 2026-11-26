import 'package:blocc/cubit/counter_cubit.dart';
import 'package:blocc/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child:const MaterialApp(title: "Course Bloc", home: MyHomePage()),
    );
  }
}


