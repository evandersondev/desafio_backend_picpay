import 'package:zard/zard.dart';

final createTransactionSchema = z.map({
  'value': z.double().positive(),
  'payer': z.string().uuid(),
  'payee': z.string().uuid(),
});
