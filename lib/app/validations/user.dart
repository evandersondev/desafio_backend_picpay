import 'package:zard/zard.dart';

final createUserSchema = z.map({
  'fullname': z.string().min(3),
  'email': z.string().email(),
  'password': z.string().min(6),
  'document': z.string().min(11),
  'type': z.string().refine((v) => ['commun', 'merchant'].contains(v)),
  'balance': z.double().positive(),
});
