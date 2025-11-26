import 'package:brain_forge/core/utils/failure/failure.dart';
import 'package:brain_forge/lib/features/home/data/repository/home_repository.dart';
import 'package:brain_forge/lib/features/home/domain/entities/character_home_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

abstract class HomeService {
  Future<Either<Failure, List<CharacterHomeEntity>>> getHomePage({required int page, String? search});
}

@Injectable(as: HomeService)
class HomeServiceImpl implements HomeService {
  const HomeServiceImpl(this._homeRepository);

  final HomeRepository _homeRepository;

  @override
  Future<Either<Failure, List<CharacterHomeEntity>>> getHomePage({required int page, String? search}) async {
    final result = await _homeRepository.getHomePage(page: page, search: search);
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.map(CharacterHomeEntity.fromModel).toList()),
    );
  }
}
