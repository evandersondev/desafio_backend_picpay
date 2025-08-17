import 'package:uuid/uuid.dart';

class Transaction {
  final String id;
  final String payerId;
  final String payeeId;
  final double value;
  final DateTime createdAt;

  Transaction({
    String? id,
    required this.payerId,
    required this.payeeId,
    required this.value,
    DateTime? createdAt,
  }) : id = id ?? Uuid().v4(),
       createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};

    result.addAll({'id': id});
    result.addAll({'payer_id': payerId});
    result.addAll({'payee_id': payeeId});
    result.addAll({'value': value});
    result.addAll({'created_at': createdAt.toIso8601String()});

    return result;
  }

  factory Transaction.fromJson(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] ?? '',
      payerId: map['payer_id'] ?? '',
      payeeId: map['payee_id'] ?? '',
      value: double.parse('${map['value']}'),
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}
