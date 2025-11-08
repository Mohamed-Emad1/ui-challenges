import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_challenge/features/home/presentation/manager/cubit/darkmode_cubit.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/chart_widgets.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/custom_floating_button.dart';

class ComputerLayout extends StatelessWidget {
  const ComputerLayout({super.key, required this.constrains});

  final BoxConstraints constrains;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        Expanded(child: ChartWidgets(constrains: constrains)),
                Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Align(
            alignment: Alignment.bottomRight,
            child: CustomFloatingButton(
              onPressed: () {
                BlocProvider.of<DarkModeCubit>(context).state is DarkModeEnabled
                    ? BlocProvider.of<DarkModeCubit>(context).disableDarkMode()
                    : BlocProvider.of<DarkModeCubit>(context).enableDarkMode();
              },
            ),
          ),
        ),
      ],
    );
  }
}
