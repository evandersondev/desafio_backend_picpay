import 'package:dartonic/dartonic.dart';
import 'package:desafio_backend_picpay/infra/database/schemas.dart';

final dartonic = Dartonic(
  'sqlite:picpay.db',
  schemas: [usersTable, transactionsTable],
);
final db = dartonic.I;
