import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'darkmode_state.dart';

class DarkModeCubit extends Cubit<DarkModeState> {
  DarkModeCubit() : super(DarkModeInitial());

  void enableDarkMode() {
    emit(DarkModeEnabled());
  }
  void disableDarkMode() {
    emit(DarkModeDisabled());
  }
}
