import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/theme.dart';



class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  String selectedCategory = 'Books';
  bool _isSubmitting = false;

  final List<_CategoryOption> _categoryOptions = [
    _CategoryOption('Books', Icons.menu_book_rounded, AppTheme.tagBooks,
        const Color(0xFF5B21B6)),
    _CategoryOption('Notes', Icons.notes_rounded, AppTheme.tagNotes,
        const Color(0xFF1D4ED8)),
    _CategoryOption('Past Papers', Icons.assignment_rounded, AppTheme.tagPapers,
        const Color(0xFF92400E)),
    _CategoryOption('Other', Icons.folder_rounded, AppTheme.tagOther,
        const Color(0xFF065F46)),
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (titleController.text.isEmpty || priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Please fill title and price',
            style: TextStyle(fontFamily: 'Poppins'),
          ),
          backgroundColor: AppTheme.error,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) {
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            '✅ Item listed successfully!',
            style: TextStyle(fontFamily: 'Poppins'),
          ),
          backgroundColor: AppTheme.success,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('List an Item'),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Upload area
            GestureDetector(
              onTap: () {},
              child: Container(
                width: double.infinity,
                height: 130,
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppTheme.accent.withOpacity(0.3),
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.accent.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.cloud_upload_outlined,
                        color: AppTheme.accent,
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Tap to upload image / file',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.accent,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'JPG, PNG, PDF up to 10MB',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Title
            _FieldLabel(label: 'Title *'),
            const SizedBox(height: 8),
            TextField(
              controller: titleController,
              style: const TextStyle(
                fontFamily: 'Poppins',
                color: AppTheme.textPrimary,
                fontSize: 15,
              ),
              decoration: const InputDecoration(
                hintText: 'e.g. Math Notes Class 10',
                prefixIcon: Icon(Icons.title_rounded,
                    color: AppTheme.textMuted, size: 20),
              ),
            ),
            const SizedBox(height: 20),
            // Description
            _FieldLabel(label: 'Description'),
            const SizedBox(height: 8),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              style: const TextStyle(
                fontFamily: 'Poppins',
                color: AppTheme.textPrimary,
                fontSize: 15,
              ),
              decoration: const InputDecoration(
                hintText:
                    'Describe your item, condition, what\'s included...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 20),
            // Category
            _FieldLabel(label: 'Category *'),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.8,
              ),
              itemCount: _categoryOptions.length,
              itemBuilder: (_, i) {
                final opt = _categoryOptions[i];
                final isSelected = selectedCategory == opt.label;
                return GestureDetector(
                  onTap: () =>
                      setState(() => selectedCategory = opt.label),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected ? opt.color : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? opt.textColor
                            : AppTheme.divider,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(opt.icon,
                            color: isSelected
                                ? opt.textColor
                                : AppTheme.textMuted,
                            size: 18),
                        const SizedBox(width: 8),
                        Text(
                          opt.label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? opt.textColor
                                : AppTheme.textSecondary,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            // Price
            _FieldLabel(label: 'Price (Rs.) *'),
            const SizedBox(height: 8),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              style: const TextStyle(
                fontFamily: 'Poppins',
                color: AppTheme.textPrimary,
                fontSize: 15,
              ),
              decoration: const InputDecoration(
                hintText: 'e.g. 200',
                prefixIcon: Icon(Icons.currency_rupee_rounded,
                    color: AppTheme.textMuted, size: 20),
              ),
            ),
            const SizedBox(height: 32),
            // Submit
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submit,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text('List Item for Sale'),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppTheme.textPrimary,
        fontFamily: 'Poppins',
      ),
    );
  }
}

class _CategoryOption {
  final String label;
  final IconData icon;
  final Color color;
  final Color textColor;

  _CategoryOption(this.label, this.icon, this.color, this.textColor);
}