class User {
  final int? id;
  final String name;
  final String email;
  final String password;
  final String? phone;
  final String? address;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    this.phone,
    this.address,
  });

  User copy({
    int? id,
    String? name,
    String? email,
    String? password,
    String? phone,
    String? address,
  }) =>
      User(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        password: password ?? this.password,
        phone: phone ?? this.phone,
        address: address ?? this.address,
      );

  static User fromJson(Map<String, Object?> json) => User(
        id: json['id'] as int?,
        name: json['name'] as String,
        email: json['email'] as String,
        password: json['password'] as String,
        phone: json['phone'] as String?,
        address: json['address'] as String?,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'password': password,
        'phone': phone,
        'address': address,
      };
}
