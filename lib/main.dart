import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:theme_bloc_cifo/bloc/theme_state.dart';
import 'package:theme_bloc_cifo/cubit/theme_cubit.dart';
import 'package:theme_bloc_cifo/cubit/theme_state.dart';
import 'package:theme_bloc_cifo/ui/pages/home_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
    // BlocProvider<ThemeBloc>(
    //   create: (context) => ThemeBloc(),
    BlocProvider<ThemeCubit>(
      create: (context) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            home: HomePage(),
            theme: state.appTheme == AppTheme.litght
                ? ThemeData.light()
                : ThemeData.dark(),
          );
        },
      ),
    );
  }
}
