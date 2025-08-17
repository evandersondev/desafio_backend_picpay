import 'dart:convert';

import 'package:http/http.dart' as http;

abstract interface class AuthorizeService {
  Future<bool> authorize();
}

class AuthorizeServiceImpl implements AuthorizeService {
  @override
  Future<bool> authorize() async {
    try {
      final response = await http.get(
        Uri.parse('https://util.devi.tools/api/v2/authorize'),
      );
      final isAuthorized =
          response.statusCode == 200 &&
          jsonDecode(response.body)['status'] != 'fail';

      return isAuthorized;
    } catch (e) {
      return false;
    }
  }
}
