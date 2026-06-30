import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/home/home_states.dart';

import '../widgets/custom_nav_bar.dart';

class ScreensHolder extends StatelessWidget {
  const ScreensHolder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = HomeCubit.get(context);

        return Scaffold(
          body: SafeArea(
            child: IndexedStack(
              index: cubit.selectedNavBarIndex,
              children: cubit.screens,
            ),
          ),
          bottomNavigationBar: const CustomBottomNavBar(),
        );
      },
    );
  }
}
