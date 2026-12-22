import 'dart:io';

import 'package:dio/dio.dart';
import 'package:library_app/services/book_service.dart';

class AuthService {
  final Dio _dio = Dio(
    BaseOptions(
      //حزمة اعدادات اساسية
      baseUrl:
          "https://artistic-supplied-shades-suits.trycloudflare.com/api/auth",
      headers: {'Accept': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<String?> login(String phone, String password) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {'phone_number': phone, 'password': password},
      );
      print("LOGIN SUCCEDD DATA: ${response.data}");
      if (response.statusCode == 200) {
        final resData = response.data;

        BookService.token = resData['token'] ?? resData['data']?['token']; //هون لنحفظ التوكن منشان نستخدمو بباقي الطلبات
        return resData['role'] ??
            resData['user']?['role'] ??
            resData['data']?['user']?['role'] ??
            resData['data']?['role'];
      }
      return null;
    } on DioException catch (e) {
      print("Login Error: ${e.response?.data ?? e.message}");
      print("LOGIN SUCCEDD DATA: ${e.response?.data}");
      return null;
    }
  }

  Future<String?> register({
    required String name,
    required String phone,
    required String dob,
    required String password,
    File? avatar,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'name': name,
        'phone_number': phone,
        'date_of_birth': dob,
        'password': password,
        'password_confirmation': password,
        if (avatar != null)
          'avatar': await MultipartFile.fromFile(
            avatar.path,
            filename: avatar.path.split('/').last,
          ),
      });

      final response = await _dio.post('/register', data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return null; // نجح بدون أخطاء
      }
      return "Failed to create account";
    } on DioException catch (e) {
      // هون بنسحب رسالة الخطأ اللي بعتها الباك إند (مثلاً: كلمة المرور قصيرة)
      final serverMessage = e.response?.data?['message'];
      if (serverMessage != null) {
        return serverMessage.toString();
      }
      return "Connection error, please try again"; // في حال النت مقطوع
    }
  }
}
