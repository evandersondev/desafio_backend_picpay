enum UserType {
  commun,
  merchant;

  static UserType fromString(String value) {
    return switch (value) {
      'commun' => UserType.commun,
      'merchant' => UserType.merchant,
      _ => throw Exception('Type is not accept'),
    };
  }
}
