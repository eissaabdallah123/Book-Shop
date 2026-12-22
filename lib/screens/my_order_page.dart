import 'package:flutter/material.dart';
import 'package:library_app/core/app_colors.dart';

class MyOrderPage extends StatefulWidget {
  const MyOrderPage({super.key});

  @override
  State<MyOrderPage> createState() => _MyOrderPageState();
}

class _MyOrderPageState extends State<MyOrderPage> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Active', 'Returned', 'Overdue'];

  final List<Map<String, dynamic>> _orders = [
    {
      'title': 'Clean Code',
      'author': 'Robert C. Martin',
      'price': 100.0,
      'borrow_date': '2026-12-10',
      'due_date': '2026-12-24',
      'status': 'Active',
      'cover': null,
    },
    {
      'title': 'Sapiens',
      'author': 'Yuval Noah Harari',
      'price': 50.0,
      'borrow_date': '2026-11-15',
      'due_date': '2026-11-29',
      'status': 'Returned',
      'cover': null,
    },
    {
      'title': 'A Brief History of Time',
      'author': 'Stephen Hawking',
      'price': 35.5,
      'borrow_date': '2026-11-01',
      'due_date': '2026-11-15',
      'status': 'Overdue',
      'cover': null,
    },
  ];
  List<Map<String, dynamic>> get _filteredOrderds {
    if (_selectedFilter == 'All') return _orders;
    return _orders
        .where((order) => order['status'] == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: AppColors.bgLight,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'My Orders',
          style: TextStyle(
            color: AppColors.darkTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = _selectedFilter == filter;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedFilter = filter);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primaryColor : Colors.white,
                      borderRadius: BorderRadius.circular(20),

                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.borderColor,
                      ),
                    ),
                    child: Text(
                      filter,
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
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filteredOrderds.length,
              itemBuilder: (context, index) {
                final order = _filteredOrderds[index];
                final String status = order['status'] ?? 'Active';

                Color statusColor = Colors.green;
                if (status == 'Returned') statusColor = Colors.grey;
                if (status == 'Overdue') statusColor = Colors.red;

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //هون رح نحط غلاف الكتاب
                      Container(
                        width: 65,
                        height: 90,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: order['cover'] != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  order['cover'],
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Icon(
                                Icons.menu_book_rounded,
                                color: AppColors.primaryColor,
                                size: 32,
                              ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    order['title'] ?? 'Book Title',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkTextColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    status,
                                    style: TextStyle(
                                      color: statusColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              order['author'] ?? 'Author',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.bodyTextColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${order['price'] ?? 0}\$',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  size: 14,
                                  color: AppColors.bodyTextColor,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    'Borrowed: ${order['borrow_date']} • Due: ${order['due_date']}',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: AppColors.bodyTextColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
