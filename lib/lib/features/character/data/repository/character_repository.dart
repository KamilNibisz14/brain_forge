import 'package:brain_forge/core/client/api_client.dart';
import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/core/utils/failure/failure.dart';
import 'package:brain_forge/lib/features/character/data/model/character_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

abstract class CharacterRepository {
  Future<Either<Failure, CharacterModel>> getCharacter(int id);
}

@Injectable(as: CharacterRepository)
class CharacterRepositoryImpl implements CharacterRepository {
  const CharacterRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<Either<Failure, CharacterModel>> getCharacter(int id) async {
    try {
      final response = await _apiClient.getCharacter(id);
      return Right(response);
    } catch (e) {
      return Left(Failure(message: l18n.errors.failedToGetCharacter));
    }
  }
}
