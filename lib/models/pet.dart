class PetData {
  const PetData({
    required this.name,
    required this.animalType,
    required this.sex,
    required this.breed,
    required this.weight,
    required this.age,
    required this.photoPath,
  });

  final String name;
  final String animalType;
  final String sex;
  final String breed;
  final String weight;
  final String age;
  final String photoPath;

  PetData copyWith({
    String? name,
    String? animalType,
    String? sex,
    String? breed,
    String? weight,
    String? age,
    String? photoPath,
  }) {
    return PetData(
      name: name ?? this.name,
      animalType: animalType ?? this.animalType,
      sex: sex ?? this.sex,
      breed: breed ?? this.breed,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      photoPath: photoPath ?? this.photoPath,
    );
  }
}
