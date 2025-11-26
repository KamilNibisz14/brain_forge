import 'package:brain_forge/core/app_constants/app_colors.dart';
import 'package:brain_forge/core/app_constants/text_styles.dart';
import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/lib/features/character/domain/entities/character_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CharacterLoadedBody extends StatelessWidget {
  const CharacterLoadedBody({super.key, required this.character});

  final CharacterEntity character;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CachedNetworkImage(
                imageUrl: character.image,
                placeholder: (context, url) => const CircularProgressIndicator(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
              SizedBox(height: 16),
              Text(character.name, style: TextStyles.h2Inter.copyWith(color: AppColors.white)),
              SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.white),
                ),
                child: Column(
                  children: [
                    _CharacterInfoWidget(title: context.l18n.character.status, value: character.status),
                    _CharacterInfoWidget(title: context.l18n.character.species, value: character.species),
                    _CharacterInfoWidget(title: context.l18n.character.type, value: character.type),
                    _CharacterInfoWidget(title: context.l18n.character.gender, value: character.gender),
                    _CharacterInfoWidget(
                      title: context.l18n.character.created,
                      value: character.created.substring(0, 10),
                      isLast: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CharacterInfoWidget extends StatelessWidget {
  const _CharacterInfoWidget({required this.title, required this.value, this.isLast = false});

  final String title;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: value.isNotEmpty,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: isLast ? null : Border(bottom: BorderSide(color: AppColors.white)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyles.bodyLargeInter.copyWith(color: AppColors.white)),
            Text(value, style: TextStyles.bodyLargeInter.copyWith(color: AppColors.white)),
          ],
        ),
      ),
    );
  }
}
