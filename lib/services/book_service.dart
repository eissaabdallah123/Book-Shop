import 'package:dio/dio.dart';

class BookService {
  //هون عنا متغير لحفظ التوكن بعد تسجيل الدخول
  static String? token;

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl:
          "https://artistic-supplied-shades-suits.trycloudflare.com/api/auth",
      headers: {'Accept': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  //هي الدالة لجلب الكتب من الداتا بيز
  Future<List<Map<String, dynamic>>> getBooks() async {
    try {
      final response = await _dio.get(
        '/book/showAll',
        options: Options(
          headers: {if (token != null) 'Authorization': 'Bearer $token'},
        ),
      );
      if (response.statusCode == 200) {
        // maps نحول البيانات القادمة من السيرفر إلى قائمة
        final List data = response.data['data'] ?? response.data;
        return List<Map<String, dynamic>>.from(data);
      }
      return [];
    } on DioException catch (e) {
      print("Get Books Error: ${e.response?.data ?? e.message}");
      return [];
    }
  }
}
