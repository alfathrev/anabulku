class UserProfileData {
  const UserProfileData({
    required this.fullName,
    required this.username,
    this.phone = '',
    this.email = '',
    this.location = '',
    this.placeOfBirth = '',
    this.dateOfBirth = '',
    this.photoPath,
  });

  final String fullName;
  final String username;
  final String phone;
  final String email;
  final String location;
  final String placeOfBirth;
  final String dateOfBirth;
  final String? photoPath;

  UserProfileData copyWith({
    String? fullName,
    String? username,
    String? phone,
    String? email,
    String? location,
    String? placeOfBirth,
    String? dateOfBirth,
    String? photoPath,
    bool clearPhoto = false,
  }) {
    return UserProfileData(
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      location: location ?? this.location,
      placeOfBirth: placeOfBirth ?? this.placeOfBirth,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      photoPath: clearPhoto ? null : photoPath ?? this.photoPath,
    );
  }
}
