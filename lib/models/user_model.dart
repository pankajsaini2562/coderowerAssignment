class UserModel {
  final int id;
  final String name;
  final String email;
  final String photoUrl;
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
  });

  /// Create model from GoogleSignInAccount

  factory UserModel.fromGoogle(dynamic user) {
    return UserModel(
      id: user.id ?? '',
      name: user.displayName ?? '',
      email: user.email ?? '',
      photoUrl: user.photoUrl ?? '',
    );
  }
}
