import 'package:darto/darto.dart';
import 'package:desafio_backend_picpay/app/controllers/transaction_controller.dart';
import 'package:injectfy/injectfy.dart';

class TransactionRoutes {
  static void routes(Router router) {
    final controller = Injectfy.get<TransactionController>();

    router.post('/', controller.create);
  }
}
