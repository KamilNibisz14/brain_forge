import 'package:brain_forge/lib/features/home/domain/entities/character_home_entity.dart';
import 'package:brain_forge/lib/features/home/presnetation/cubit/home_cubit.dart';
import 'package:brain_forge/lib/features/home/presnetation/widgets/home_character_widget.dart';
import 'package:brain_forge/lib/features/home/presnetation/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeLoadedBody extends StatelessWidget {
  const HomeLoadedBody({super.key, required this.characters});

  final List<CharacterHomeEntity> characters;

  @override
  Widget build(BuildContext context) {
    final isLoadingMore = context.select<HomeCubit, bool>(
      (cubit) => cubit.state.maybeMap(loaded: (s) => s.isLoadingMore, orElse: () => false),
    );
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        final metrics = notification.metrics;
        if (metrics.extentAfter < 200 &&
            (notification is ScrollUpdateNotification || notification is OverscrollNotification)) {
          context.read<HomeCubit>().loadMore();
        }
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
            sliver: SliverToBoxAdapter(child: SearchWidget()),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => HomeCharacterWidget(character: characters[index]),
                childCount: characters.length,
              ),
            ),
          ),
          if (isLoadingMore)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(child: SizedBox(height: 24, width: 24, child: CircularProgressIndicator(strokeWidth: 2))),
              ),
            ),
        ],
      ),
    );
  }
}
