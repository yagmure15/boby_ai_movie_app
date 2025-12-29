import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class PrettyDioLoggerInterceptor extends PrettyDioLogger {
  PrettyDioLoggerInterceptor()
    : super(
        requestHeader: kDebugMode, // Sadece debug mode'da header'ları logla
        requestBody: kDebugMode, // Body'leri debug modda göster
        responseHeader: kDebugMode, // Response header'ları debug modda göster
        responseBody: kDebugMode, // Response body'leri kapalı (çok büyük)
        error: true,
        compact: true,
        maxWidth: 90,
        logPrint: (object) {
          // log yazdırma
        },
      );
}
