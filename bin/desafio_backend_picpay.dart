import 'package:darto/darto.dart';
import 'package:desafio_backend_picpay/app/config/inject.dart';
import 'package:desafio_backend_picpay/app/routes/transaction_routes.dart';
import 'package:desafio_backend_picpay/app/routes/user_routes.dart';
import 'package:desafio_backend_picpay/infra/database/db.dart';

void main() async {
  Inject.init();
  await dartonic.sync();

  final app = Darto();

  app.use('/users', UserRoutes.routes);
  app.use('/transfer', TransactionRoutes.routes);

  app.listen(3000, () {
    print('Server is running on port 3000');
  });
}
