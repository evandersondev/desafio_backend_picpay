import 'package:darto/darto.dart';
import 'package:desafio_backend_picpay/app/dtos/create_transaction_dto.dart';
import 'package:desafio_backend_picpay/app/validations/transaction.dart';
import 'package:desafio_backend_picpay/domain/use_cases/create_transaction_usecase.dart';

class TransactionController {
  final CreateTransactionUsecase _createTransactionUsecase;

  TransactionController({
    required CreateTransactionUsecase createTransactionUsecase,
  }) : _createTransactionUsecase = createTransactionUsecase;

  Handler create(Request req, Response res) async {
    final body = createTransactionSchema.parse(await req.body);

    final dto = CreateTransactionDto.fromJson(body);
    final transaction = await _createTransactionUsecase.execute(dto);

    return res.status(CREATED).json({
      'transaction_id': transaction.id,
      'value': transaction.value,
    });
  }
}
