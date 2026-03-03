class DataException implements Exception {
  final int statusCode;
  final String message;

  const DataException({required this.message, this.statusCode = 0});

  factory DataException.fromMap(Map<String, dynamic> map) {
    return DataException(
      statusCode: int.tryParse((map['status'] ?? '0').toString()) ?? 0,
      message: map['message'] ?? '',
    );
  }
}
