import 'package:desafio_backend_picpay/app/controllers/transaction_controller.dart';
import 'package:desafio_backend_picpay/app/controllers/user_controller.dart';
import 'package:desafio_backend_picpay/domain/use_cases/create_transaction_usecase.dart';
import 'package:desafio_backend_picpay/domain/use_cases/create_user_usecase.dart';
import 'package:desafio_backend_picpay/domain/use_cases/get_all_users_usecase.dart';
import 'package:desafio_backend_picpay/infra/repositores/transaction_repository.dart';
import 'package:desafio_backend_picpay/infra/repositores/user_repository.dart';
import 'package:desafio_backend_picpay/infra/services/authorize_service.dart';
import 'package:desafio_backend_picpay/infra/services/notify_service.dart';
import 'package:injectfy/injectfy.dart';

class Inject {
  static init() {
    final injectfy = Injectfy.I;

    injectfy.registerSingleton<UserRepository>(() => UserRepositoryImpl());
    injectfy.registerFactory<CreateUserUsecase>(
      () => CreateUserUsecase(repository: injectfy()),
    );
    injectfy.registerFactory<GetAllUsersUsecase>(
      () => GetAllUsersUsecase(repository: injectfy()),
    );
    injectfy.registerFactory<UserController>(
      () => UserController(
        createUserUsecase: injectfy(),
        allUsersUsecase: injectfy(),
      ),
    );

    injectfy.registerFactory<AuthorizeService>(() => AuthorizeServiceImpl());
    injectfy.registerFactory<NotifyService>(() => NotifyServiceImpl());

    injectfy.registerSingleton<TransactionRepository>(
      () => TransactionRepositoryImpl(),
    );
    injectfy.registerFactory<CreateTransactionUsecase>(
      () => CreateTransactionUsecase(
        transactionRepository: injectfy(),
        userRepository: injectfy(),
        authorizeService: injectfy(),
        notifyService: injectfy(),
      ),
    );
    injectfy.registerFactory<TransactionController>(
      () => TransactionController(createTransactionUsecase: injectfy()),
    );
  }
}
