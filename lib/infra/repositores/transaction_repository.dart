import 'package:dartonic/dartonic.dart';
import 'package:desafio_backend_picpay/domain/entities/transaction.dart';
import 'package:desafio_backend_picpay/domain/entities/user.dart';
import 'package:desafio_backend_picpay/infra/database/db.dart';

abstract interface class TransactionRepository {
  Future<Transaction> transfer(User payer, User payee, double value);
}

class TransactionRepositoryImpl implements TransactionRepository {
  @override
  Future<Transaction> transfer(User payer, User payee, double value) async {
    await db.transaction((tx) async {
      await tx
          .update('users')
          .set({'balance': payer.balance - value})
          .where(eq('users.id', payer.id));

      await tx
          .update('users')
          .set({'balance': payee.balance + value})
          .where(eq('users.id', payee.id));
    });

    final transaction = Transaction(
      payerId: payer.id,
      payeeId: payee.id,
      value: value,
    );

    final result =
        await db.insert('transactions').values(transaction.toJson()).returning()
            as List;
    return Transaction.fromJson(result.first);
  }
}
