class ProfileModel {
  final int id;
  final String? firstName;
  final String? lastName;
  final String phone;
  final String username;
  final String language;
  final List<String> roles;
  final List<String> missingFields;

  ProfileModel({
    required this.id,
    this.firstName,
    this.lastName,
    required this.phone,
    required this.username,
    required this.language,
    required this.roles,
    required this.missingFields,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json["id"],
      firstName: json["firstName"],
      lastName: json["lastName"],
      phone: json["phone"],
      username: json["username"],
      language: json["language"],
      roles: List<String>.from(json["roles"] ?? []),
      missingFields: List<String>.from(json["missingFields"] ?? []),
    );
  }
}
