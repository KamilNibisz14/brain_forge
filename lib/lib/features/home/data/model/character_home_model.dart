class CharacterHomeModel {
  final int id;
  final String name;
  final String image;

  const CharacterHomeModel({required this.id, required this.name, required this.image});

  factory CharacterHomeModel.fromJson(Map<String, dynamic> json) {
    return CharacterHomeModel(id: json['id'] as int, name: json['name'] as String, image: json['image'] as String);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image': image};
  }
}
