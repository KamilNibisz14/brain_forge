import 'package:brain_forge/lib/features/character/data/model/character_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CharacterModel', () {
    test('fromJson parses minimal required fields', () {
      final json = {
        'id': 1,
        'name': 'Rick Sanchez',
        'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        'status': 'Alive',
        'species': 'Human',
        'type': '',
        'gender': 'Male',
        'url': 'https://rickandmortyapi.com/api/character/1',
        'created': '2017-11-04T18:48:46.250Z',
      };

      final model = CharacterModel.fromJson(json);

      expect(model.id, 1);
      expect(model.name, 'Rick Sanchez');
      expect(model.image, contains('/avatar/1.jpeg'));
      expect(model.status, 'Alive');
      expect(model.species, 'Human');
      expect(model.type, '');
      expect(model.gender, 'Male');
      expect(model.url, 'https://rickandmortyapi.com/api/character/1');
      expect(model.created, '2017-11-04T18:48:46.250Z');
    });

    test('toJson returns the same essential fields', () {
      final model = CharacterModel(
        id: 2,
        name: 'Morty Smith',
        image: 'https://rickandmortyapi.com/api/character/avatar/2.jpeg',
        status: 'Alive',
        species: 'Human',
        type: '',
        gender: 'Male',
        url: 'https://rickandmortyapi.com/api/character/2',
        created: '2017-11-04T18:50:21.651Z',
      );

      final json = model.toJson();

      expect(json['id'], 2);
      expect(json['name'], 'Morty Smith');
      expect(json['image'], contains('/avatar/2.jpeg'));
      expect(json['status'], 'Alive');
      expect(json['species'], 'Human');
      expect(json['type'], '');
      expect(json['gender'], 'Male');
      expect(json['url'], 'https://rickandmortyapi.com/api/character/2');
      expect(json['created'], '2017-11-04T18:50:21.651Z');
    });
  });
}
