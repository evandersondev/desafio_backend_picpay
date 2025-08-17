import '../../domain/value_objects/type.dart';

class CreateUserDto {
  final String fullname;
  final String document;
  final String email;
  final String password;
  final UserType type;
  final double balance;

  CreateUserDto({
    required this.fullname,
    required this.document,
    required this.email,
    required this.password,
    required this.type,
    required this.balance,
  });

  factory CreateUserDto.fromJson(Map<String, dynamic> map) {
    return CreateUserDto(
      fullname: map['fullname'] ?? '',
      document: map['document'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      type: UserType.fromString(map['type']),
      balance: map['balance']?.toDouble() ?? 0.0,
    );
  }
}
