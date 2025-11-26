import 'package:brain_forge/lib/features/character/data/model/character_model.dart';
import 'package:brain_forge/lib/features/home/data/model/home_page_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio) = _ApiClient;

  @GET('/character')
  Future<HomePageModel> getHomePage(@Query('page') int page, {@Query('name') String? search});

  @GET('/character/{id}')
  Future<CharacterModel> getCharacter(@Path('id') int id);
}
