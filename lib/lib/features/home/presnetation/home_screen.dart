import 'package:brain_forge/core/app_constants/app_colors.dart';
import 'package:brain_forge/core/app_constants/text_styles.dart';
import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/core/injection/injection.dart';
import 'package:brain_forge/core/presentation/app_scaffold.dart';
import 'package:brain_forge/lib/features/home/presnetation/cubit/home_cubit.dart';
import 'package:brain_forge/lib/features/home/presnetation/widgets/home_loaded_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const name = '/';
  static const path = '/';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: BlocProvider(create: (context) => inject<HomeCubit>()..init(), child: const _Body()),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        state.maybeMap(
          failure: (state) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.red,
              content: Text(
                state.failure.message ?? l18n.errors.failedToGetHomePage,
                style: TextStyles.bodyLargeInter.copyWith(color: AppColors.black),
              ),
            ),
          ),
          orElse: () => null,
        );
      },
      builder: (context, state) {
        return state.maybeMap(
          loading: (state) => const Center(child: CircularProgressIndicator()),
          loaded: (state) => HomeLoadedBody(characters: state.characters),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
