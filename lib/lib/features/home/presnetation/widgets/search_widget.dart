import 'package:brain_forge/core/app_constants/app_colors.dart';
import 'package:brain_forge/core/app_constants/text_styles.dart';
import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/lib/features/home/presnetation/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key, this.initialValue = ''});
  final String initialValue;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      onChanged: (value) {
        context.read<HomeCubit>().searchWithDebounce(value);
      },
      style: TextStyles.bodyLargeInter.copyWith(color: AppColors.white),
      decoration: InputDecoration(
        hintText: context.l18n.home.search,
        hintStyle: TextStyles.bodyLargeInter.copyWith(color: AppColors.grey),
        prefixIcon: Icon(Icons.search, color: AppColors.grey),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey, width: 1),
        ),
      ),
    );
  }
}
