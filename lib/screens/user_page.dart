import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:library_app/screens/book_details_page.dart';
import 'package:library_app/screens/profile_page.dart';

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

  //الوان الصفحة اذا حبينا نغير
  final Color _primaryColor = const Color(0xFF4F46E5);
  final Color _darkTextColor = const Color(0xFF0F172A);
  final Color _bodyTextColor = const Color(0xFF475569);
  final Color _borderColor = const Color(0xFFE2E8f0);
  final Color _bgLight = const Color(0xFFF8FAFC);

  // 3. تصنيفات ديناميكية (مؤقتة للتجربة لحين ربطها بالباك إند)
  final List<String> _categories = [
    'All',
    'Science',
    'Art',
    'Historical',
    'Programming',
    'Novels',
  ];

  // 4. قائمة كتب تجريبية للتصميم (مؤقتة لحين ربطها بالباك إند)
  final List<Map<String, dynamic>> _books = [
    {
      'title': 'Clean Code',
      'author': 'Robert C. Martin',
      'category': 'Programming',
      'rating': 4.8,
      'available': 3,
      'copies': 10,
      'publish_date': '2008',
      'price': 100,
      'cover': null, // رح نعرض غلاف افتراضي أنيق إذا ما في صورة
    },
    {
      'title': 'A Brief History of Time',
      'author': 'Stephen Hawking',
      'category': 'Science',
      'rating': 4.9,
      'available': 5,
      'copies': 12,
      'publish_date': '1988',
      'price': 35.5,
      'cover': null,
    },
    {
      'title': 'The Story of Art',
      'author': 'E.H. Gombrich',
      'category': 'Art',
      'rating': 4.7,
      'available': 0, // مثال لكتاب غير متاح حالياً
      'copies': 4,
      'publish_date': '1950',
      'price': 25,
      'cover': null,
    },
    {
      'title': 'Sapiens',
      'author': 'Yuval Noah Harari',
      'category': 'Historical',
      'rating': 4.6,
      'available': 2,
      'copies': 8,
      'publish_date': '2011',
      'price': 50,
      'cover': null,
    },
  ];
  // دالة ذكية بتفلتر الكتب تلقائيا حسب التصنيف وحسب نص البحث سوا!
  List<Map<String, dynamic>> get _filteredBooks {
    return _books.where((book) {
      final matchesCategory =
          _selectedCategory == 'All' || book['category'] == _selectedCategory;
      final matchesSearch =
          book['title'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          book['author'].toLowerCase().contains(_searchQuery.toLowerCase());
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
    return Scaffold(
      backgroundColor: _bgLight,
      body: _currentNavIndex == 2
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
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: Color(0xFFE2E8F0),

                          child: Icon(
                            Icons.person_rounded,
                            color: Color(0xFF94A3B8),
                            size: 30,
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Library Home',
                          style: TextStyle(
                            fontSize: 25,
                            color: _darkTextColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: _borderColor),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.notifications_none_rounded,
                              color: _darkTextColor,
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
                        border: Border.all(color: _borderColor, width: 1.5),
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
                            color: _primaryColor,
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
                              color: isSelected ? _primaryColor : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? _primaryColor
                                    : _borderColor,
                              ),
                            ),
                            child: Text(
                              category,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : _bodyTextColor,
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
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = _filteredBooks[index];
                        final bool isAvailable = book['available'] > 0;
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
                              border: Border.all(color: _borderColor),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 65,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    color: _primaryColor.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  child: Icon(
                                    Icons.menu_book_rounded,
                                    color: _primaryColor,
                                    size: 32,
                                  ),
                                ),
                                SizedBox(width: 14),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        book['title'],
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: _darkTextColor,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        book['author'],
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: _bodyTextColor,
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
                                            book['rating'].toString(),
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: _darkTextColor,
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
        selectedItemColor: _primaryColor,
        unselectedItemColor: _bodyTextColor,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_rounded),
            label: 'My Orders',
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
