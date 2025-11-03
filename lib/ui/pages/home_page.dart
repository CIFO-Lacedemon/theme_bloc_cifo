import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theme_bloc_cifo/bloc/theme_bloc.dart';
import 'package:theme_bloc_cifo/bloc/theme_event.dart';
import 'package:theme_bloc_cifo/cubit/theme_cubit.dart';
import 'package:theme_bloc_cifo/cubit/theme_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // final int randInt = Random().nextInt(10);

            // print(randInt);

            // context.read<ThemeBloc>().add(ChangeThemeEvent(randInt: randInt));

            // if (context.read<ThemeCubit>().state.appTheme == AppTheme.dark) {
            //   context.read<ThemeCubit>().changeTheme(true);
            // } else {
            //   context.read<ThemeCubit>().changeTheme(false);
            // }

            context.read<ThemeCubit>().changeTheme();
          },
          child: Text('Change Theme'),
        ),
      ),
    );
  }
}
