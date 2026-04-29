
import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/theme.dart';

class StudyItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final String category;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback? onFavorite;
 
  const StudyItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.category,
    required this.onTap,
    this.isFavorite = false,
    this.onFavorite,
  });
 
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.divider),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon box
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _categoryColor(category),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _categoryIcon(category),
                color: _categoryTextColor(category),
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      fontFamily: 'Poppins',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                      fontFamily: 'Poppins',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _categoryColor(category),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _categoryTextColor(category),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.success,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Favorite
            GestureDetector(
              onTap: onFavorite,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  key: ValueKey(isFavorite),
                  color: isFavorite ? Colors.red : AppTheme.textMuted,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}