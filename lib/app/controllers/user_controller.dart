import 'package:darto/darto.dart';
import 'package:desafio_backend_picpay/app/dtos/create_user_dto.dart';
import 'package:desafio_backend_picpay/app/validations/user.dart';
import 'package:desafio_backend_picpay/domain/use_cases/create_user_usecase.dart';
import 'package:desafio_backend_picpay/domain/use_cases/get_all_users_usecase.dart';

class UserController {
  final CreateUserUsecase _createUserUsecase;
  final GetAllUsersUsecase _allUsersUsecase;

  UserController({
    required CreateUserUsecase createUserUsecase,
    required GetAllUsersUsecase allUsersUsecase,
  }) : _createUserUsecase = createUserUsecase,
       _allUsersUsecase = allUsersUsecase;

  Handler create(Request req, Response res) async {
    final body = createUserSchema.parse(await req.body);

    final dto = CreateUserDto.fromJson(body);
    final user = await _createUserUsecase.execute(dto);

    return res.status(CREATED).json({'userId': user.id});
  }

  Handler findAll(Request req, Response res) async {
    final users = await _allUsersUsecase.execute();

    return res.status(OK).json({'data': users.map((u) => u.toJson()).toList()});
  }
}
