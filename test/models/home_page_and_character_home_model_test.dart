import 'package:brain_forge/lib/features/home/data/model/character_home_model.dart';
import 'package:brain_forge/lib/features/home/data/model/home_page_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CharacterHomeModel', () {
    test('fromJson/toJson roundtrip', () {
      final json = {'id': 10, 'name': 'Birdperson', 'image': 'https://example.com/bird.jpeg'};
      final model = CharacterHomeModel.fromJson(json);
      expect(model.id, 10);
      expect(model.name, 'Birdperson');
      expect(model.image, contains('bird.jpeg'));

      final back = model.toJson();
      expect(back, json);
    });
  });

  group('HomePageModel', () {
    test('parses results list to CharacterHomeModel list', () {
      final json = {
        'results': [
          {'id': 1, 'name': 'Rick', 'image': 'rick.png'},
          {'id': 2, 'name': 'Morty', 'image': 'morty.png'},
        ],
      };

      final page = HomePageModel.fromJson(json);
      expect(page.results.length, 2);
      expect(page.results[0].name, 'Rick');
      expect(page.results[1].name, 'Morty');
    });

    test('handles missing results as empty list', () {
      final page = HomePageModel.fromJson({});
      expect(page.results, isEmpty);
    });
  });
}
