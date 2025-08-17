import 'package:bcrypt/bcrypt.dart';
import 'package:desafio_backend_picpay/app/dtos/create_user_dto.dart';
import 'package:desafio_backend_picpay/domain/entities/user.dart';
import 'package:desafio_backend_picpay/infra/repositores/user_repository.dart';
import 'package:uuid/uuid.dart';

class CreateUserUsecase {
  final UserRepository _repository;

  CreateUserUsecase({required UserRepository repository})
    : _repository = repository;

  Future<User> execute(CreateUserDto dto) async {
    final userExists = await _repository.findByEmail(dto.email);

    if (userExists != null) {
      throw Exception('User Already exists.');
    }

    final passwordHash = BCrypt.hashpw(
      dto.password,
      BCrypt.gensalt(logRounds: 6),
    );

    final newUser = User(
      id: Uuid().v4(),
      fullname: dto.fullname,
      document: dto.document,
      email: dto.email,
      password: passwordHash,
      type: dto.type,
      balance: dto.balance,
    );

    final user = await _repository.create(newUser);
    return user;
  }
}
