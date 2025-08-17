import 'package:http/http.dart' as http;

abstract interface class NotifyService {
  Future<void> notify();
}

class NotifyServiceImpl implements NotifyService {
  @override
  Future<void> notify() async {
    await http.post(Uri.parse('https://util.devi.tools/api/v1/notify'));
  }
}
