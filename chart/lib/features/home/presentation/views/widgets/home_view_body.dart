import 'package:flutter/material.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/computer_layout.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/phone_layout.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/tablet_layout.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Define breakpoints
        if (constraints.maxWidth < 600) {
          // Phone layout
          return PhoneLayout(
            constrains: constraints,
          );
        } else if (constraints.maxWidth < 1024) {
          // Tablet layout
          return TabletLayout(constrains: constraints,);
        } else {
          // Desktop/Computer layout
          return ComputerLayout(constrains: constraints,);
        }
      },
    );
  }
}
