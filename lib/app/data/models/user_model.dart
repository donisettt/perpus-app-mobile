class UserModel {
  int? id;
  String? nama;
  String? email;
  String? password;

  UserModel({this.id, this.nama, this.email, this.password});

  // Mengubah Map dari database ke Objek
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      nama: map['nama'],
      email: map['email'],
      password: map['password'],
    );
  }

  // Mengubah Objek ke Map untuk disimpan di database
  Map<String, dynamic> toMap() {
    return {'id': id, 'nama': nama, 'email': email, 'password': password};
  }

  // Get initials for avatar
  String getInitials() {
    if (nama == null || nama!.isEmpty) return '?';
    List<String> names = nama!.split(' ');
    if (names.length == 1) {
      return names[0][0].toUpperCase();
    }
    return (names[0][0] + names[names.length - 1][0]).toUpperCase();
  }

  // Copy with method for easy updating
  UserModel copyWith({int? id, String? nama, String? email, String? password}) {
    return UserModel(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
