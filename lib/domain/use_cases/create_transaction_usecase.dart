import 'package:desafio_backend_picpay/app/dtos/create_transaction_dto.dart';
import 'package:desafio_backend_picpay/domain/entities/transaction.dart';
import 'package:desafio_backend_picpay/domain/value_objects/type.dart';
import 'package:desafio_backend_picpay/infra/repositores/user_repository.dart';

import '../../infra/repositores/transaction_repository.dart';
import '../../infra/services/authorize_service.dart';
import '../../infra/services/notify_service.dart';

class CreateTransactionUsecase {
  final TransactionRepository _transactionRepository;
  final UserRepository _userRepository;
  final AuthorizeService _authorizeService;
  final NotifyService _notifyService;

  CreateTransactionUsecase({
    required TransactionRepository transactionRepository,
    required UserRepository userRepository,
    required AuthorizeService authorizeService,
    required NotifyService notifyService,
  }) : _transactionRepository = transactionRepository,
       _userRepository = userRepository,
       _authorizeService = authorizeService,
       _notifyService = notifyService;

  Future<Transaction> execute(CreateTransactionDto dto) async {
    final payer = await _userRepository.findById(dto.payerId);
    final payee = await _userRepository.findById(dto.payeeId);

    if (payee == null || payer == null) {
      throw Exception('You need pass a payer and payee.');
    }

    if (payer.type == UserType.merchant) {
      throw Exception("Merchant can't be send money.");
    }

    if (payer.id == payee.id) {
      throw Exception('Payer dont send money youself.');
    }

    if (payer.balance < dto.value) {
      throw Exception('Payer dont have a suficient balance.');
    }

    final isAuthorized = await _authorizeService.authorize();
    if (!isAuthorized) {
      throw Exception('Authorization failed.');
    }

    final transaction = _transactionRepository.transfer(
      payer,
      payee,
      dto.value,
    );
    await _notifyService.notify();
    return transaction;
  }
}
