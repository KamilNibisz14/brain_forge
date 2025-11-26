import 'package:brain_forge/core/app_constants/app_colors.dart';
import 'package:brain_forge/core/app_constants/text_styles.dart';
import 'package:brain_forge/lib/features/character/presentation/character_screen.dart';
import 'package:brain_forge/lib/features/home/domain/entities/character_home_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeCharacterWidget extends StatelessWidget {
  const HomeCharacterWidget({super.key, required this.character});

  final CharacterHomeEntity character;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(CharacterScreen.name, extra: character.id),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CachedNetworkImage(
              imageUrl: character.image,
              placeholder: (context, url) => const CircularProgressIndicator(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Text(
              character.name,
              style: TextStyles.bodyLargeInter.copyWith(color: AppColors.white),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
