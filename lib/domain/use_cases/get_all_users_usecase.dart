import 'package:desafio_backend_picpay/domain/entities/user.dart';

import '../../infra/repositores/user_repository.dart';

class GetAllUsersUsecase {
  final UserRepository _repository;

  GetAllUsersUsecase({required UserRepository repository})
    : _repository = repository;

  Future<List<User>> execute() async {
    final users = await _repository.findAll();

    return users;
  }
}
