
import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/theme.dart';


class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({super.key});

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {
  final List<_ListingItem> _listings = [
    _ListingItem(
        title: 'Mathematics Complete Notes',
        category: 'Notes',
        price: 'Rs. 200',
        status: 'Active'),
    _ListingItem(
        title: 'Physics Textbook (9th)',
        category: 'Books',
        price: 'Rs. 350',
        status: 'Active'),
    _ListingItem(
        title: 'Biology Past Papers 5 Years',
        category: 'Past Papers',
        price: 'Rs. 150',
        status: 'Sold'),
    _ListingItem(
        title: 'Chemistry Formula Book',
        category: 'Books',
        price: 'Rs. 100',
        status: 'Active'),
  ];

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Delete Listing?',
          style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 17),
        ),
        content: const Text(
          'This item will be permanently removed from your listings.',
          style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(
                  color: AppTheme.textSecondary, fontFamily: 'Poppins'),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() => _listings.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Listing deleted',
                    style: TextStyle(fontFamily: 'Poppins'),
                  ),
                  backgroundColor: AppTheme.error,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(
                  color: AppTheme.error,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Color _categoryColor(String cat) {
    switch (cat) {
      case 'Books':
        return AppTheme.tagBooks;
      case 'Notes':
        return AppTheme.tagNotes;
      case 'Past Papers':
        return AppTheme.tagPapers;
      default:
        return AppTheme.tagOther;
    }
  }

  Color _categoryTextColor(String cat) {
    switch (cat) {
      case 'Books':
        return const Color(0xFF5B21B6);
      case 'Notes':
        return const Color(0xFF1D4ED8);
      case 'Past Papers':
        return const Color(0xFF92400E);
      default:
        return const Color(0xFF065F46);
    }
  }

  IconData _categoryIcon(String cat) {
    switch (cat) {
      case 'Books':
        return Icons.menu_book_rounded;
      case 'Notes':
        return Icons.notes_rounded;
      case 'Past Papers':
        return Icons.assignment_rounded;
      default:
        return Icons.folder_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('My Listings'),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: _listings.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inventory_2_outlined,
                      size: 70, color: AppTheme.textMuted),
                  const SizedBox(height: 16),
                  const Text(
                    'No listings yet',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Start selling your study materials!',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textMuted,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/add'),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Add First Item'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Summary bar
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      _SummaryChip(
                          label: 'Total',
                          value: '${_listings.length}',
                          color: AppTheme.accent),
                      const SizedBox(width: 16),
                      _SummaryChip(
                          label: 'Active',
                          value: '${_listings.where((l) => l.status == 'Active').length}',
                          color: AppTheme.success),
                      const SizedBox(width: 16),
                      _SummaryChip(
                          label: 'Sold',
                          value: '${_listings.where((l) => l.status == 'Sold').length}',
                          color: AppTheme.warning),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    itemCount: _listings.length,
                    itemBuilder: (_, i) {
                      final item = _listings[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.divider),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: _categoryColor(item.category),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _categoryIcon(item.category),
                                color: _categoryTextColor(item.category),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.textPrimary,
                                      fontFamily: 'Poppins',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        item.price,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.success,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: item.status == 'Active'
                                              ? AppTheme.success
                                                  .withOpacity(0.1)
                                              : AppTheme.warning
                                                  .withOpacity(0.15),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          item.status,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: item.status == 'Active'
                                                ? AppTheme.success
                                                : AppTheme.warning,
                                            fontFamily: 'Poppins',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Actions
                            IconButton(
                              icon: const Icon(
                                Icons.edit_rounded,
                                color: AppTheme.accent,
                                size: 20,
                              ),
                              onPressed: () {},
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 34,
                                minHeight: 34,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: AppTheme.error,
                                size: 20,
                              ),
                              onPressed: () => _confirmDelete(i),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 34,
                                minHeight: 34,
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        backgroundColor: AppTheme.accent,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          'Add Item',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}

class _ListingItem {
  final String title;
  final String category;
  final String price;
  final String status;

  _ListingItem({
    required this.title,
    required this.category,
    required this.price,
    required this.status,
  });
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 6),
        Text(
          '$value $label',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: color,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }
}