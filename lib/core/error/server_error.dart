class PrimaryServerException implements Exception {
  final String error;
  final String message;
  final int code;

  PrimaryServerException({
    required this.error,
    required this.code,
    required this.message,
  });

  factory PrimaryServerException.fromMap(Map<String, dynamic> map) {
    return PrimaryServerException(
      error: map['error']?.toString() ?? '',
      message: map['message']?.toString() ?? '',
      code: map['code'] is int
          ? map['code'] as int
          : int.tryParse('${map['code']}') ?? 0,
    );
  }

  @override
  String toString() => message.isNotEmpty ? message : error;
}
