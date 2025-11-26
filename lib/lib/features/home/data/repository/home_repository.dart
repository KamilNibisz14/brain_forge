import 'package:brain_forge/core/client/api_client.dart';
import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/core/utils/failure/failure.dart';
import 'package:brain_forge/lib/features/home/data/model/character_home_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<CharacterHomeModel>>> getHomePage({required int page, String? search});
}

@Injectable(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<Either<Failure, List<CharacterHomeModel>>> getHomePage({required int page, String? search}) async {
    try {
      final response = await _apiClient.getHomePage(page, search: search);
      return Right(response.results);
    } catch (e) {
      return Left(Failure(message: l18n.errors.failedToGetHomePage));
    }
  }
}
