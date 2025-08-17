import 'package:dartonic/dartonic.dart';

final usersTable = sqliteTable('users', {
  'id': text().primaryKey(),
  'fullname': text().notNull(),
  'email': text().notNull().unique(),
  'document': text().notNull().unique(),
  'password': text().notNull(),
  'type': text(enumerate: ['commun', 'merchant']),
  'balance': real().$default(0),
});

final transactionsTable = sqliteTable('transactions', {
  'id': text().primaryKey(),
  'value': real().notNull(),
  'payer_id': text().references(() => 'users.id'),
  'payee_id': text().references(() => 'users.id'),
  'created_at': datetime().defaultNow(),
});
