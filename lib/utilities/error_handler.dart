import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ErrorHandler {
  static String extractMessage(dynamic e) {
    if (e is DioException) {
      if (e.response != null && e.response!.data != null) {
        if (e.response!.data is Map) {
          return e.response!.data['message'] ?? "خطای ناشناخته از سمت سرور";
        }
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          return "زمان اتصال به سرور تمام شد. اینترنت خود را چک کنید.";
        case DioExceptionType.connectionError:
          return "دسترسی به اینترنت مقدور نیست. شبکه را بررسی کنید.";
        case DioExceptionType.receiveTimeout:
          return "سرور در زمان مناسب پاسخ نداد.";
        default:
          return "خطایی در برقراری ارتباط با سرور رخ داد.";
      }
    } else {
      if (kDebugMode) {
        return "خطای کدنویسی: ${e.toString()}";
      } else {
        return "مشکلی در اجرای برنامه رخ داد. لطفا دوباره تلاش کنید.";
      }
    }
  }
}
