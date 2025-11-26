import 'package:brain_forge/lib/features/character/data/model/character_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_entity.freezed.dart';

@freezed
abstract class CharacterEntity with _$CharacterEntity {
  const factory CharacterEntity({
    required int id,
    required String name,
    required String image,
    required String status,
    required String species,
    required String type,
    required String gender,
    required String created,
  }) = _CharacterEntity;

  factory CharacterEntity.fromModel(CharacterModel model) => CharacterEntity(
    id: model.id,
    name: model.name,
    image: model.image,
    status: model.status,
    species: model.species,
    type: model.type,
    gender: model.gender,
    created: model.created,
  );
}
