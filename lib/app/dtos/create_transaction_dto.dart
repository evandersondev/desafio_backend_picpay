class CreateTransactionDto {
  final String payerId;
  final String payeeId;
  final double value;

  CreateTransactionDto({
    required this.payerId,
    required this.payeeId,
    required this.value,
  });

  factory CreateTransactionDto.fromJson(Map<String, dynamic> map) {
    return CreateTransactionDto(
      payerId: map['payer'] ?? '',
      payeeId: map['payee'] ?? '',
      value: map['value']?.toDouble() ?? 0.0,
    );
  }
}
