enum UserRole { brand, creator, admin }

class UserModel {
  final String uid;
  final String email;
  final UserRole role;
  final bool isProfileComplete;

  UserModel({
    required this.uid,
    required this.email,
    required this.role,
    this.isProfileComplete = false,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      uid: id,
      email: map['email'] ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == map['role'],
        orElse: () => UserRole.creator,
      ),
      isProfileComplete: map['isProfileComplete'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'role': role.toString().split('.').last,
      'isProfileComplete': isProfileComplete,
    };
  }
}
