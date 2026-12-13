class UserModel {
    final int id;
    final String name;
    final String email;
    final String phone;
    final String role;
    final bool isActive;

    UserModel({
        required this.id,
        required this.name,
        required this.email,
        required this.phone,
        required this.role,
        required this.isActive,
    });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      role: json['role']?.toString() ?? 'customer',
      isActive: json['is_active'] == true || json['is_active'] == 1,
    );
  }
}