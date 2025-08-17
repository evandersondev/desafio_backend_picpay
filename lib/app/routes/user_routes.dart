import 'package:darto/darto.dart';
import 'package:desafio_backend_picpay/app/controllers/user_controller.dart';
import 'package:injectfy/injectfy.dart';

class UserRoutes {
  static void routes(Router router) {
    final controller = Injectfy.get<UserController>();

    router.get('/', controller.findAll);
    router.post('/', controller.create);
  }
}
