class StudyItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String price;
  final String sellerName;
  final String sellerContact;
  final bool isFavorite;

  const StudyItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.sellerName,
    required this.sellerContact,
    this.isFavorite = false,
  });
}

final List<StudyItem> dummyItems = [
  const StudyItem(
    id: '1',
    title: 'Mathematics Complete Notes',
    description:
        'Complete Class 10 Math notes including all chapters, solved exercises, and past paper questions. Handwritten and neatly organized.',
    category: 'Notes',
    price: 'Rs. 200',
    sellerName: 'Ali Ahmed',
    sellerContact: '0300-1234567',
  ),
  const StudyItem(
    id: '2',
    title: 'Physics Textbook (9th)',
    description:
        'Punjab Curriculum Physics book for Class 9. Slightly used, all pages intact. Perfect condition.',
    category: 'Books',
    price: 'Rs. 350',
    sellerName: 'Sara Khan',
    sellerContact: '0311-9876543',
  ),
  const StudyItem(
    id: '3',
    title: 'Biology Past Papers 5 Years',
    description:
        'Solved past papers for Biology from 2019-2023. Includes marking schemes and model answers.',
    category: 'Past Papers',
    price: 'Rs. 150',
    sellerName: 'Usman Tariq',
    sellerContact: '0333-5554444',
  ),
  const StudyItem(
    id: '4',
    title: 'Chemistry Formula Book',
    description:
        'Handy formula reference booklet for O-Level Chemistry. Laminated pages, very durable.',
    category: 'Books',
    price: 'Rs. 100',
    sellerName: 'Fatima Noor',
    sellerContact: '0321-7778888',
  ),
  const StudyItem(
    id: '5',
    title: 'English Grammar Notes',
    description:
        'Comprehensive grammar notes including tenses, active/passive, direct/indirect speech with examples.',
    category: 'Notes',
    price: 'Rs. 180',
    sellerName: 'Hamza Malik',
    sellerContact: '0345-6665555',
  ),
  const StudyItem(
    id: '6',
    title: 'Computer Science A-Level Book',
    description:
        'Cambridge A-Level CS book by Sylvia Langfield. Great condition, useful for AS and A2.',
    category: 'Books',
    price: 'Rs. 600',
    sellerName: 'Zara Siddiqui',
    sellerContact: '0312-3332222',
  ),
];