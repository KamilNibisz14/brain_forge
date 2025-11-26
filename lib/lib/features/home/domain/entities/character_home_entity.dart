import 'package:brain_forge/lib/features/home/data/model/character_home_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_home_entity.freezed.dart';

@freezed
abstract class CharacterHomeEntity with _$CharacterHomeEntity {
  const factory CharacterHomeEntity({required int id, required String name, required String image}) =
      _CharacterHomeEntity;

  factory CharacterHomeEntity.fromModel(CharacterHomeModel model) =>
      CharacterHomeEntity(id: model.id, name: model.name, image: model.image);
}
