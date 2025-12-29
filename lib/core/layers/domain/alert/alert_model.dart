/// Alert Model - Hata mesajları için kullanılır
class AlertModel {
  const AlertModel({required this.message, this.title, this.data});

  factory AlertModel.fromException(Exception exception) {
    return AlertModel(message: exception.toString(), title: 'Hata');
  }

  factory AlertModel.fromString(String message, {String? title}) {
    return AlertModel(message: message, title: title);
  }
  final String message;
  final String? title;
  final Map<String, dynamic>? data;

  @override
  String toString() => title != null ? '$title: $message' : message;
}
