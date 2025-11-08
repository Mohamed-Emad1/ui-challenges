part of 'darkmode_cubit.dart';

@immutable
sealed class DarkModeState {}

final class DarkModeInitial extends DarkModeState {}
final class DarkModeEnabled extends DarkModeState {}
final class DarkModeDisabled extends DarkModeState {}
