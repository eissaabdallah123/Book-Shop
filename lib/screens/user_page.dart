import 'package:provider/provider.dart';
import 'package:library_app/providers/library_provider.dart';
import 'package:library_app/models/book_model.dart';
import 'package:library_app/screens/cart_page.dart';

import 'package:flutter/material.dart';
import 'package:library_app/screens/book_details_page.dart';
import 'package:library_app/screens/my_order_page.dart';
import 'package:library_app/screens/profile_page.dart';
import 'package:library_app/core/app_colors.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  int _currentNavIndex = 0; //هون لنشوف نحنا اي صفحة مختارين من الشريط السفلي
  String _selectedCategory = 'All'; //هون لنشوف التصنيف المختار حاليا
  String _searchQuery = ''; // نص البحث
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = [
    'All',
    'Science',
    'Art',
    'Historical',
    'Programming',
    'Novels',
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) context.read<LibraryProvider>().fetchBooks();
    });
  }

  // دالة ذكية بتفلتر الكتب تلقائيا حسب التصنيف وحسب نص البحث سوا!
  List<BookModel> _getFilteredBooks(List<BookModel> allBooks) {
    return allBooks.where((book) {
      final matchesCategory =
          _selectedCategory == 'All' || book.category == _selectedCategory;
      final matchesSearch =
          book.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          book.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibraryProvider>();
    final filteredBooks = _getFilteredBooks(provider.books);

    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: _currentNavIndex == 1
          ? const MyOrderPage()
          : _currentNavIndex == 2
          ? const CartPage()
          : _currentNavIndex == 3
          ? const ProfilePage()
          : SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() => _currentNavIndex = 2);
                          },
                          child: CircleAvatar(
                            radius: 22,
                            backgroundColor: Color(0xFFE2E8F0),
                            backgroundImage: provider.userAvatar != null
                                ? NetworkImage(provider.userAvatar!)
                                : null,

                            child: Icon(
                              Icons.person_rounded,
                              color: Color(0xFF94A3B8),
                              size: 30,
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Library Home',
                          style: TextStyle(
                            fontSize: 25,
                            color: AppColors.darkTextColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.borderColor),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.notifications_none_rounded,
                              color: AppColors.darkTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() => _searchQuery = value);
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 15),
                          hintText: 'Search books or authors',
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        final isSelected = _selectedCategory == category;
                        return GestureDetector(
                          onTap: () {
                            setState(() => _selectedCategory = category);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primaryColor
                                    : AppColors.borderColor,
                              ),
                            ),
                            child: Text(
                              category,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.bodyTextColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                  Expanded(
                    child: provider.isLoading
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          )
                        : filteredBooks.isEmpty
                        ? Center(
                            child: Text(
                              'No books found',
                              style: TextStyle(
                                color: AppColors.bodyTextColor,
                                fontSize: 16,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: filteredBooks.length,
                            itemBuilder: (context, index) {
                              final book = filteredBooks[index];
                              final bool isAvailable = book.available > 0;
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          BookDetailsPage(book: book),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 14),
                                  padding: const EdgeInsets.all(12),

                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.borderColor,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 65,
                                        height: 90,
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryColor
                                              .withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),

                                        child: Icon(
                                          Icons.menu_book_rounded,
                                          color: AppColors.primaryColor,
                                          size: 32,
                                        ),
                                      ),
                                      SizedBox(width: 14),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    book.title,
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: AppColors
                                                          .darkTextColor,
                                                    ),
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    context
                                                        .read<LibraryProvider>()
                                                        .toggleFavorite(book);
                                                  },
                                                  child: Icon(
                                                    (book.isFavorite)
                                                        ? Icons.favorite_rounded
                                                        : Icons
                                                              .favorite_border_rounded,
                                                    color: (book.isFavorite)
                                                        ? Colors.red
                                                        : AppColors
                                                              .bodyTextColor,
                                                    size: 22,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              book.author,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: AppColors.bodyTextColor,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.star_rounded,
                                                  color: Colors.amber,
                                                  size: 18,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  book.rating.toString(),
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        AppColors.darkTextColor,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                const Spacer(),
                                                Text(
                                                  isAvailable
                                                      ? 'Available'
                                                      : 'Out of Stock',
                                                  style: TextStyle(
                                                    color: isAvailable
                                                        ? Colors.green
                                                        : Colors.red,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() => _currentNavIndex = index);
        },
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.bodyTextColor,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_rounded),
            label: 'My Orders',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: provider.cartItems.isNotEmpty,
              label: Text('${provider.cartItems.length}'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
