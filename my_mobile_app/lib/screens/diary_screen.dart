import 'package:material_ui/material_ui.dart';

enum Mood {
  awful('Awful', Icons.sentiment_very_dissatisfied),
  bad('Bad', Icons.sentiment_dissatisfied),
  okay('Okay', Icons.sentiment_neutral),
  good('Good', Icons.sentiment_satisfied),
  great('Great', Icons.sentiment_very_satisfied);

  const Mood(this.label, this.icon);

  final String label;
  final IconData icon;
}

class DiaryEntry {
  DiaryEntry({
    required this.title,
    required this.body,
    required this.mood,
    required this.date,
  });

  String title;
  String body;
  Mood mood;
  DateTime date;
}

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  static const Color background = Color(0xFFF4F4F4);
  static const Color containerColor = Color(0xFFEAEAEA);
  static const Color borderColor = Color(0xFFDCDCDC);
  static const Color chipColor = Color(0xFFDADADA);
  static const Color darkGrey = Color(0xFF898989);

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  final List<String> weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  // Mood for each day of the current week (Mon -> Sun). null = not logged.
  final List<Mood?> weekMoods = [
    Mood.good,
    Mood.okay,
    Mood.great,
    Mood.bad,
    null,
    null,
    null,
  ];

  final List<DiaryEntry> entries = [
    DiaryEntry(
      title: 'A slow Sunday walk',
      body: 'Long loop by the river, coffee after. Felt calm for once.',
      mood: Mood.good,
      date: DateTime.now(),
    ),
    DiaryEntry(
      title: 'Deadline stress',
      body: 'Too many tabs open, but I got it done in the end.',
      mood: Mood.bad,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    DiaryEntry(
      title: 'Dinner with family',
      body: 'Mom made her soup. It felt really warm at the table.',
      mood: Mood.great,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  int get _todayIndex => DateTime.now().weekday - 1;

  Mood? get _todayMood => weekMoods[_todayIndex];

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final isToday = date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
    if (isToday) return 'Today';
    return '${date.day} ${_months[date.month - 1]}';
  }

  String _headerDate() {
    final now = DateTime.now();
    return '${now.day} ${_months[now.month - 1]} ${now.year}';
  }

  void _setTodayMood(Mood mood) {
    setState(() {
      weekMoods[_todayIndex] = mood;
    });
  }

  void _showEntryDialog({DiaryEntry? existing, int? index}) {
    final titleController =
        TextEditingController(text: existing?.title ?? '');
    final bodyController =
        TextEditingController(text: existing?.body ?? '');
    Mood mood = existing?.mood ?? _todayMood ?? Mood.okay;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: background,
              title: Text(existing == null ? 'New entry' : 'Edit entry'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        hintText: 'Title',
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: bodyController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: 'Write about your day...',
                      ),
                    ),
                    const SizedBox(height: 15),
                    DropdownButtonFormField<Mood>(
                      initialValue: mood,
                      decoration: const InputDecoration(
                        labelText: 'Mood',
                      ),
                      items: Mood.values.map((value) {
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
                            mood = value;
                          });
                        }
                      },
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
                      if (existing != null && index != null) {
                        entries[index]
                          ..title = titleController.text.trim()
                          ..body = bodyController.text.trim()
                          ..mood = mood;
                      } else {
                        entries.insert(
                          0,
                          DiaryEntry(
                            title: titleController.text.trim(),
                            body: bodyController.text.trim(),
                            mood: mood,
                            date: DateTime.now(),
                          ),
                        );
                        // New entry today also sets today's mood.
                        weekMoods[_todayIndex] = mood;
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

  void _deleteEntry(int index) {
    setState(() {
      entries.removeAt(index);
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

  // MOOD SELECTOR ("How are you feeling today?")
  Widget _buildMoodSelector(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(13 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15 * scale),
        border: Border.all(color: borderColor, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How are you feeling today?',
            style: TextStyle(
              fontSize: 14 * scale,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 14 * scale),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: Mood.values.map((mood) {
              final isSelected = _todayMood == mood;

              return GestureDetector(
                onTap: () => _setTodayMood(mood),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 44 * scale,
                      height: 44 * scale,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.black : chipColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        mood.icon,
                        size: 26 * scale,
                        color: isSelected ? Colors.white : darkGrey,
                      ),
                    ),
                    SizedBox(height: 6 * scale),
                    Text(
                      mood.label,
                      style: TextStyle(
                        fontSize: 9 * scale,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w400,
                        color: isSelected ? Colors.black : darkGrey,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // WEEKLY MOOD STRIP
  Widget _buildWeekStrip(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(13 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15 * scale),
        border: Border.all(color: borderColor, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'This week',
                  style: TextStyle(
                    fontSize: 14 * scale,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              Text(
                '${weekMoods.whereType<Mood>().length}/7 logged',
                style: TextStyle(
                  fontSize: 9 * scale,
                  color: darkGrey,
                ),
              ),
            ],
          ),
          SizedBox(height: 12 * scale),
          Row(
            children: List.generate(7, (dayIndex) {
              final mood = weekMoods[dayIndex];
              final isToday = dayIndex == _todayIndex;

              return Expanded(
                child: Column(
                  children: [
                    Text(
                      weekdays[dayIndex],
                      style: TextStyle(
                        fontSize: 9 * scale,
                        fontWeight:
                            isToday ? FontWeight.w700 : FontWeight.w400,
                        color:
                            isToday ? Colors.black : Colors.grey.shade600,
                      ),
                    ),
                    SizedBox(height: 6 * scale),
                    Container(
                      width: 25 * scale,
                      height: 25 * scale,
                      decoration: BoxDecoration(
                        color: mood != null ? Colors.black : chipColor,
                        borderRadius: BorderRadius.circular(7 * scale),
                        border: isToday
                            ? Border.all(color: Colors.black, width: 1.5)
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: mood != null
                          ? Icon(
                              mood.icon,
                              color: Colors.white,
                              size: 15 * scale,
                            )
                          : Text(
                              '${dayIndex + 1}',
                              style: TextStyle(
                                fontSize: 9 * scale,
                                color: Colors.black54,
                              ),
                            ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildEntryCard(DiaryEntry entry, int index, double scale) {
    return GestureDetector(
      onTap: () => _showEntryDialog(existing: entry, index: index),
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
              // Entry information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.title,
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
                              _deleteEntry(index);
                            }
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete entry'),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 8 * scale),

                    // Mood + date
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8 * scale,
                            vertical: 3 * scale,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius:
                                BorderRadius.circular(20 * scale),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                entry.mood.icon,
                                size: 12 * scale,
                                color: Colors.white,
                              ),
                              SizedBox(width: 4 * scale),
                              Text(
                                entry.mood.label,
                                style: TextStyle(
                                  fontSize: 9 * scale,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Text(
                          _formatDate(entry.date),
                          style: TextStyle(
                            fontSize: 9 * scale,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10 * scale),

                    Text(
                      entry.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11 * scale,
                        height: 1.35,
                        color: darkGrey,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 10 * scale),

              // Full-height image placeholder
              Container(
                width: 72 * scale,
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
                                  'Diary',
                                  style: TextStyle(
                                    fontSize: 29 * scale,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 4 * scale),
                                Text(
                                  _headerDate(),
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

                      // MOOD SELECTOR
                      _buildMoodSelector(scale),

                      SizedBox(height: 14 * scale),

                      // WEEKLY MOOD STRIP
                      _buildWeekStrip(scale),

                      SizedBox(height: 18 * scale),

                      // ENTRIES CONTAINER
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
                                  'Recent Entries',
                                  style: TextStyle(
                                    fontSize: 14 * scale,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () => _showEntryDialog(),
                                  icon: Icon(
                                    Icons.add,
                                    size: 20 * scale,
                                  ),
                                ),
                                PopupMenuButton<String>(
                                  iconSize: 19 * scale,
                                  onSelected: (value) {
                                    if (value == 'clear') {
                                      setState(() {
                                        entries.clear();
                                      });
                                    } else if (value == 'reset') {
                                      setState(() {
                                        for (var i = 0;
                                            i < weekMoods.length;
                                            i++) {
                                          weekMoods[i] = null;
                                        }
                                      });
                                    }
                                  },
                                  itemBuilder: (context) => const [
                                    PopupMenuItem(
                                      value: 'reset',
                                      child: Text('Reset week moods'),
                                    ),
                                    PopupMenuItem(
                                      value: 'clear',
                                      child: Text('Clear all entries'),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            SizedBox(height: 7 * scale),

                            if (entries.isEmpty)
                              Padding(
                                padding: EdgeInsets.all(25 * scale),
                                child: const Center(
                                  child: Text(
                                    'No entries yet. Tap + to write one.',
                                  ),
                                ),
                              ),

                            ...List.generate(
                              entries.length,
                              (index) => _buildEntryCard(
                                entries[index],
                                index,
                                scale,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 18 * scale),

                      Center(
                        child: Text(
                          'Write it down, let it go.',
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
