import '../value_objects/type.dart';

class User {
  final String id;
  final String fullname;
  final String document;
  final String email;
  final String password;
  final UserType type;
  final double balance;

  User({
    required this.id,
    required this.fullname,
    required this.document,
    required this.email,
    required this.password,
    required this.type,
    required this.balance,
  });

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};

    result.addAll({'id': id});
    result.addAll({'fullname': fullname});
    result.addAll({'document': document});
    result.addAll({'email': email});
    result.addAll({'password': password});
    result.addAll({'type': type.name});
    result.addAll({'balance': balance});

    return result;
  }

  factory User.fromJson(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      fullname: map['fullname'] ?? '',
      document: map['document'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      type: UserType.fromString(map['type']),
      balance: double.parse('${map['balance']}'),
    );
  }
}
