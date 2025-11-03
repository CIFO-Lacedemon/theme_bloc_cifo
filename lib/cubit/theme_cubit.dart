import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theme_bloc_cifo/cubit/theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState.initial());

  void changeTheme() {
    if (state.appTheme == AppTheme.litght) {
      emit(state.copyWith(appTheme: AppTheme.dark));
    } else {
      emit(state.copyWith(appTheme: AppTheme.litght));
    }
  }
}
