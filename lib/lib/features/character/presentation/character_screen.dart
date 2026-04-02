import 'package:brain_forge/core/app_constants/app_colors.dart';
import 'package:brain_forge/core/app_constants/text_styles.dart';
import 'package:brain_forge/core/bloc/signal/utils/signal_stream_listner.dart';
import 'package:brain_forge/core/injection/injection.dart';
import 'package:brain_forge/core/presentation/app_scaffold.dart';
import 'package:brain_forge/lib/features/character/presentation/cubit/character_cubit.dart';
import 'package:brain_forge/lib/features/character/presentation/widgets/character_loaded_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CharacterScreen extends StatelessWidget {
  const CharacterScreen({required this.id, super.key});
  static const name = '/character';
  static const path = '/character';

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => inject<CharacterCubit>()..init(id),
      child: Builder(
        builder: (context) {
          return AppScaffold(
            appBar: AppBar(
              backgroundColor: AppColors.black,
              title: Text('Character', style: TextStyles.h2Inter.copyWith(color: AppColors.white)),
              centerTitle: true,
              leading: IconButton(
                onPressed: () => context.read<CharacterCubit>().goBack(),
                icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.white),
              ),
            ),
            child: const _Body(),
          );
        },
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return StreamListener<CharacterSignal>(
      stream: context.read<CharacterCubit>().signal,
      listener: (context, signal) {
        signal.maybeMap(
          goBack: (_) {
            context.pop();
          },
          orElse: () {},
        );
      },
      child: BlocConsumer<CharacterCubit, CharacterState>(
        listener: (context, state) {
          state.maybeMap(
            error: (state) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: AppColors.red,
                content: Text(state.message, style: TextStyles.bodyLargeInter.copyWith(color: AppColors.black)),
              ),
            ),
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeMap(
            loading: (state) => const Center(child: CircularProgressIndicator()),
            loaded: (state) => CharacterLoadedBody(character: state.character),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
