import 'package:doc_diff_app/core/utils/app_colors.dart';
import 'package:doc_diff_app/features/comparison/presentation/manager/files_cubit/files_cubit.dart';
import 'package:doc_diff_app/features/comparison/presentation/widgets/home_body.dart';
import 'package:doc_diff_app/features/comparison/presentation/widgets/home_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FilesCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Column(
          children: [
            HomeHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: HomeBody(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
