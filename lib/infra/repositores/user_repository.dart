import 'package:dartonic/dartonic.dart';
import 'package:desafio_backend_picpay/domain/entities/user.dart';
import 'package:desafio_backend_picpay/infra/database/db.dart';

abstract interface class UserRepository {
  Future<User> create(User user);
  Future<User?> findByEmail(String email);
  Future<User?> findById(String id);
  Future<List<User>> findAll();
}

class UserRepositoryImpl implements UserRepository {
  @override
  Future<User> create(User user) async {
    final result =
        await db.insert('users').values(user.toJson()).returning() as List;

    return User.fromJson(result.first);
  }

  @override
  Future<List<User>> findAll() async {
    final resutl = await db.select().from('users') as List;

    return resutl.map((u) => User.fromJson(u)).toList();
  }

  @override
  Future<User?> findByEmail(String email) async {
    final result =
        await db.select().from('users').where(eq('users.email', email)) as List;

    if (result.isEmpty) {
      return null;
    }

    return User.fromJson(result.first);
  }

  @override
  Future<User?> findById(String id) async {
    final result =
        await db.select().from('users').where(eq('users.id', id)) as List;

    if (result.isEmpty) {
      return null;
    }

    return User.fromJson(result.first);
  }
}
