import 'package:brain_forge/core/utils/failure/failure.dart';
import 'package:brain_forge/lib/features/character/data/repository/character_repository.dart';
import 'package:brain_forge/lib/features/character/domain/entities/character_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

abstract class CharacterService {
  Future<Either<Failure, CharacterEntity>> getCharacter(int id);
}

@Injectable(as: CharacterService)
class CharacterServiceImpl implements CharacterService {
  const CharacterServiceImpl(this._characterRepository);

  final CharacterRepository _characterRepository;

  @override
  Future<Either<Failure, CharacterEntity>> getCharacter(int id) async {
    final result = await _characterRepository.getCharacter(id);
    return result.fold((failure) => Left(failure), (success) => Right(CharacterEntity.fromModel(success)));
  }
}
