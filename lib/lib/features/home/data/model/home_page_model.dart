import 'package:brain_forge/lib/features/home/data/model/character_home_model.dart';

class HomePageModel {
  final List<CharacterHomeModel> results;

  const HomePageModel({required this.results});

  factory HomePageModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> resultsJson = json['results'] as List<dynamic>? ?? const [];
    return HomePageModel(
      results: resultsJson.map((e) => CharacterHomeModel.fromJson(e as Map<String, dynamic>)).toList(growable: false),
    );
  }

  Map<String, dynamic> toJson() {
    return {'results': results.map((e) => e.toJson()).toList(growable: false)};
  }
}
