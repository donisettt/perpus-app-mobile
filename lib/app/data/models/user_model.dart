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
}
