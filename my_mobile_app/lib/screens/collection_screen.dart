import 'package:material_ui/material_ui.dart';

enum CollectionType {
  movie('Movie', 'Movies', Icons.movie_outlined),
  book('Book', 'Books', Icons.menu_book_outlined),
  other('Other', 'Other', Icons.collections_bookmark_outlined);

  const CollectionType(this.label, this.pluralLabel, this.icon);

  final String label;
  final String pluralLabel;
  final IconData icon;
}

class CollectionItem {
  CollectionItem({
    required this.title,
    required this.creator,
    required this.type,
    required this.rating,
    this.notes = '',
  });

  String title;
  String creator; // director / author / maker
  CollectionType type;
  int rating; // 0 = not rated, 1-5 stars
  String notes;
}

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  static const Color background = Color(0xFFF4F4F4);
  static const Color containerColor = Color(0xFFEAEAEA);
  static const Color borderColor = Color(0xFFDCDCDC);
  static const Color chipColor = Color(0xFFDADADA);
  static const Color darkGrey = Color(0xFF898989);

  CollectionType? _filter; // null = All
  bool _sortByRating = false;

  final List<CollectionItem> items = [
    CollectionItem(
      title: 'Spirited Away',
      creator: 'Hayao Miyazaki',
      type: CollectionType.movie,
      rating: 5,
      notes: 'Rewatched it twice this year.',
    ),
    CollectionItem(
      title: 'Norwegian Wood',
      creator: 'Haruki Murakami',
      type: CollectionType.book,
      rating: 4,
      notes: 'Quiet and melancholic.',
    ),
    CollectionItem(
      title: 'Blade Runner 2049',
      creator: 'Denis Villeneuve',
      type: CollectionType.movie,
      rating: 4,
      notes: 'Gorgeous visuals, slow pacing.',
    ),
    CollectionItem(
      title: 'Atomic Habits',
      creator: 'James Clear',
      type: CollectionType.book,
      rating: 3,
      notes: 'Useful, a bit repetitive.',
    ),
    CollectionItem(
      title: 'Vinyl: Kind of Blue',
      creator: 'Miles Davis',
      type: CollectionType.other,
      rating: 5,
      notes: 'Found at a flea market.',
    ),
  ];

  List<CollectionItem> get _visibleItems {
    final list = items
        .where((item) => _filter == null || item.type == _filter)
        .toList();

    if (_sortByRating) {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return list;
  }

  double? _averageRating(List<CollectionItem> list) {
    final rated = list.where((item) => item.rating > 0).toList();
    if (rated.isEmpty) return null;
    final total = rated.fold<int>(0, (sum, item) => sum + item.rating);
    return total / rated.length;
  }

  void _showItemDialog({CollectionItem? existing}) {
    final titleController =
        TextEditingController(text: existing?.title ?? '');
    final creatorController =
        TextEditingController(text: existing?.creator ?? '');
    final notesController =
        TextEditingController(text: existing?.notes ?? '');
    CollectionType type =
        existing?.type ?? _filter ?? CollectionType.movie;
    int rating = existing?.rating ?? 0;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: background,
              title: Text(existing == null ? 'Add to collection' : 'Edit item'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        hintText: 'Title',
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: creatorController,
                      decoration: const InputDecoration(
                        hintText: 'Director / Author',
                      ),
                    ),
                    const SizedBox(height: 15),
                    DropdownButtonFormField<CollectionType>(
                      initialValue: type,
                      decoration: const InputDecoration(
                        labelText: 'Type',
                      ),
                      items: CollectionType.values.map((value) {
                        return DropdownMenuItem(
                          value: value,
                          child: Row(
                            children: [
                              Icon(value.icon, size: 20),
                              const SizedBox(width: 10),
                              Text(value.label),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            type = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Rating',
                      style: TextStyle(fontSize: 12, color: darkGrey),
                    ),
                    const SizedBox(height: 6),
                    _buildStars(
                      rating,
                      30,
                      onChanged: (value) {
                        setDialogState(() {
                          // Tapping the same star again clears the rating.
                          rating = value == rating ? 0 : value;
                        });
                      },
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Notes (optional)',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  onPressed: () {
                    if (titleController.text.trim().isEmpty) return;

                    setState(() {
                      if (existing != null) {
                        existing
                          ..title = titleController.text.trim()
                          ..creator = creatorController.text.trim()
                          ..type = type
                          ..rating = rating
                          ..notes = notesController.text.trim();
                      } else {
                        items.insert(
                          0,
                          CollectionItem(
                            title: titleController.text.trim(),
                            creator: creatorController.text.trim(),
                            type: type,
                            rating: rating,
                            notes: notesController.text.trim(),
                          ),
                        );
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: Text(existing == null ? 'Add' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _deleteItem(CollectionItem item) {
    setState(() {
      items.remove(item);
    });
  }

  Widget _buildLogo(double scale) {
    return Container(
      width: 72 * scale,
      height: 72 * scale,
      decoration: const BoxDecoration(
        color: Color(0xFFCAD3DC),
      ),
      alignment: Alignment.center,
      child: Text(
        'Logo place\nholder',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 9 * scale,
          letterSpacing: 0.3,
          color: Colors.black,
        ),
      ),
    );
  }

  // Row of 5 stars. If onChanged is null the stars are display-only.
  Widget _buildStars(
    int rating,
    double size, {
    ValueChanged<int>? onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starValue = index + 1;
        final filled = starValue <= rating;

        final star = Icon(
          filled ? Icons.star_rounded : Icons.star_outline_rounded,
          size: size,
          color: filled ? Colors.black : const Color(0xFFB5B5B5),
        );

        if (onChanged == null) return star;

        return GestureDetector(
          onTap: () => onChanged(starValue),
          child: star,
        );
      }),
    );
  }

  // FILTER CHIPS
  Widget _buildFilterChips(double scale) {
    final options = <CollectionType?>[null, ...CollectionType.values];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((option) {
          final isSelected = _filter == option;
          final label = option == null ? 'All' : option.pluralLabel;

          return Padding(
            padding: EdgeInsets.only(right: 8 * scale),
            child: GestureDetector(
              onTap: () => setState(() => _filter = option),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: EdgeInsets.symmetric(
                  horizontal: 16 * scale,
                  vertical: 8 * scale,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : containerColor,
                  borderRadius: BorderRadius.circular(20 * scale),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.black54,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // SUMMARY (items / average / 5-star count)
  Widget _buildSummary(double scale) {
    final visible = _visibleItems;
    final average = _averageRating(visible);
    final fiveStars = visible.where((item) => item.rating == 5).length;

    Widget stat(String value, String label) {
      return Expanded(
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22 * scale,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 2 * scale),
            Text(
              label,
              style: TextStyle(
                fontSize: 9 * scale,
                color: darkGrey,
              ),
            ),
          ],
        ),
      );
    }

    Widget divider() {
      return Container(
        width: 0.8,
        height: 30 * scale,
        color: borderColor,
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 13 * scale,
        vertical: 16 * scale,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15 * scale),
        border: Border.all(color: borderColor, width: 0.8),
      ),
      child: Row(
        children: [
          stat('${visible.length}', 'Items'),
          divider(),
          stat(average == null ? '-' : average.toStringAsFixed(1),
              'Avg rating'),
          divider(),
          stat('$fiveStars', '5-star picks'),
        ],
      ),
    );
  }

  Widget _buildItemCard(CollectionItem item, double scale) {
    return GestureDetector(
      onTap: () => _showItemDialog(existing: item),
      child: Container(
        margin: EdgeInsets.only(bottom: 14 * scale),
        padding: EdgeInsets.all(12 * scale),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15 * scale),
          border: Border.all(
            color: borderColor,
            width: 0.8,
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Item information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 17 * scale,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          padding: EdgeInsets.zero,
                          iconSize: 19 * scale,
                          onSelected: (value) {
                            if (value == 'delete') {
                              _deleteItem(item);
                            }
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete item'),
                            ),
                          ],
                        ),
                      ],
                    ),

                    if (item.creator.isNotEmpty)
                      Text(
                        item.creator,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11 * scale,
                          color: Colors.black54,
                        ),
                      ),

                    SizedBox(height: 10 * scale),

                    // Type chip
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8 * scale,
                        vertical: 3 * scale,
                      ),
                      decoration: BoxDecoration(
                        color: chipColor,
                        borderRadius: BorderRadius.circular(20 * scale),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.type.icon,
                            size: 12 * scale,
                            color: Colors.black87,
                          ),
                          SizedBox(width: 4 * scale),
                          Text(
                            item.type.label,
                            style: TextStyle(
                              fontSize: 9 * scale,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 10 * scale),

                    // Rating (tap a star to rate directly on the card)
                    _buildStars(
                      item.rating,
                      20 * scale,
                      onChanged: (value) {
                        setState(() {
                          item.rating = value == item.rating ? 0 : value;
                        });
                      },
                    ),

                    if (item.notes.isNotEmpty) ...[
                      SizedBox(height: 8 * scale),
                      Text(
                        item.notes,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11 * scale,
                          height: 1.35,
                          color: darkGrey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              SizedBox(width: 10 * scale),

              // Full-height image placeholder (poster / cover)
              Container(
                width: 82 * scale,
                decoration: BoxDecoration(
                  color: const Color(0xFFCAD3DC),
                  borderRadius: BorderRadius.circular(10 * scale),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Image\nplaceholder',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9 * scale,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleItems;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final scale = (constraints.maxWidth / 390).clamp(0.82, 1.15);

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                25 * scale,
                15 * scale,
                25 * scale,
                25 * scale,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // HEADER
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Collection',
                                  style: TextStyle(
                                    fontSize: 29 * scale,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 4 * scale),
                                Text(
                                  'movies, books & more',
                                  style: TextStyle(
                                    fontSize: 14 * scale,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _buildLogo(scale),
                        ],
                      ),

                      SizedBox(height: 25 * scale),

                      // SUMMARY
                      _buildSummary(scale),

                      SizedBox(height: 14 * scale),

                      // FILTER CHIPS
                      _buildFilterChips(scale),

                      SizedBox(height: 14 * scale),

                      // ITEMS CONTAINER
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(13 * scale),
                        decoration: BoxDecoration(
                          color: containerColor,
                          borderRadius: BorderRadius.circular(22 * scale),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  _sortByRating
                                      ? 'Top Rated'
                                      : 'Recently Added',
                                  style: TextStyle(
                                    fontSize: 14 * scale,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () => _showItemDialog(),
                                  icon: Icon(
                                    Icons.add,
                                    size: 20 * scale,
                                  ),
                                ),
                                PopupMenuButton<String>(
                                  iconSize: 19 * scale,
                                  onSelected: (value) {
                                    setState(() {
                                      if (value == 'rating') {
                                        _sortByRating = true;
                                      } else if (value == 'recent') {
                                        _sortByRating = false;
                                      } else if (value == 'clear') {
                                        items.clear();
                                      }
                                    });
                                  },
                                  itemBuilder: (context) => const [
                                    PopupMenuItem(
                                      value: 'recent',
                                      child: Text('Sort by recent'),
                                    ),
                                    PopupMenuItem(
                                      value: 'rating',
                                      child: Text('Sort by rating'),
                                    ),
                                    PopupMenuItem(
                                      value: 'clear',
                                      child: Text('Clear collection'),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            SizedBox(height: 7 * scale),

                            if (visible.isEmpty)
                              Padding(
                                padding: EdgeInsets.all(25 * scale),
                                child: const Center(
                                  child: Text(
                                    'Nothing here yet. Tap + to add one.',
                                  ),
                                ),
                              ),

                            ...visible.map(
                              (item) => _buildItemCard(item, scale),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 18 * scale),

                      Center(
                        child: Text(
                          'Keep what you love.',
                          style: TextStyle(
                            fontSize: 12 * scale,
                            color: Colors.black54,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
