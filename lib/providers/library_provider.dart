import 'package:flutter/material.dart';
import 'package:library_app/models/book_model.dart';
import 'package:library_app/services/book_service.dart';

class LibraryProvider extends ChangeNotifier {
  List<BookModel> books = [];
  List<Map<String, dynamic>> cartItems = [];
  double walletBalance = 100.0;
  bool isLoading = false;
  String? userAvatar; // رابط صورة المستخدم القادمة من الباك إند (أو null للصورة الافتراضية)
  String userName = 'Eissa Abdallah';

  // دالة لتحديث بيانات المستخدم بعد تسجيل الدخول أو تعديل البروفايل
  void setUserData({required String name, String? avatar}) {
    userName = name;
    userAvatar = avatar;
    notifyListeners(); // يحدّث الصورة في UserPage و ProfilePage معاً
  }

  // 1. جلب الكتب من السيرفر وتحديث الواجهة تلقائياً
  Future<void> fetchBooks() async {
    isLoading = true;
    notifyListeners();

    final rawBooks = await BookService().getBooks();
    books = rawBooks.map((item) => BookModel.fromJson(item)).toList();

    isLoading = false;
    notifyListeners();
  }

  // 2. تبديل حالة المفضلة وتحديث القلب في كل الشاشات
  void toggleFavorite(BookModel book) {
    book.isFavorite = !book.isFavorite;
    notifyListeners();
  }

  // 3. إضافة كتاب للسلة أو زيادة كميته
  void addToCart(BookModel book) {
    final index = cartItems.indexWhere((item) => item['book'].id == book.id);
    if (index != -1) {
      cartItems[index]['quantity']++;
    } else {
      cartItems.add({'book': book, 'quantity': 1});
    }
    notifyListeners();
  }

  // 4. حذف كتاب من السلة
  void removeFromCart(int index) {
    cartItems.removeAt(index);
    notifyListeners();
  }

  // 5. حساب المجموع الكلي للسلة
  double get totalCartPrice {
    double total = 0.0;
    for (var item in cartItems) {
      total += (item['book'].price) * (item['quantity']);
    }
    return total;
  }
}
