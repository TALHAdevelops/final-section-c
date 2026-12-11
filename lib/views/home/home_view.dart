import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'Home screen — next implementation step',
          style: TextStyle(color: AppColors.darkText),
        ),
      ),
    );
  }
}
