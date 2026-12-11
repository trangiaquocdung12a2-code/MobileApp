
import 'package:material_ui/material_ui.dart';

class HabitTrackerScreen extends StatefulWidget {
  const HabitTrackerScreen({super.key});

  @override
  State<HabitTrackerScreen> createState() =>
      _HabitTrackerScreenState();
}

class Habit {
  Habit({
    required this.name,
    required this.frequency,
    required this.days,
  });

  String name;
  String frequency;
  List<bool> days;
}

class _HabitTrackerScreenState extends State<HabitTrackerScreen> {
  static const Color background = Color(0xFFF4F4F4);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color darkGrey = Color(0xFF898989);

  final List<String> weekdays = [
    'M', 'T', 'W', 'T', 'F', 'S', 'S'
  ];
  

  final List<Habit> habits = [
  Habit(
    name: 'Get up early',
    frequency: 'Every day',
    days: [false, true, true, true, false, false, false],
  ),
  Habit(
    name: 'Reading',
    frequency: '5 times a week',
    days: [true, true, true, true, false, false, false],
  ),
  Habit(
    name: 'Journaling',
    frequency: 'Mo, Tu, Fr',
    days: [true, true, false, false, true, false, false],
  ),
  Habit(
    name: 'Workout',
    frequency: 'Mo, We, Fr',
    days: [true, false, true, false, true, false, false],
  ),
  
];

  void _addHabit() {
    final controller = TextEditingController();
    String frequency = 'Every day';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: background,
              title: const Text('Add a habit'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Habit name',
                    ),
                  ),
                  const SizedBox(height: 15),
                  DropdownButtonFormField<String>(
                    initialValue: frequency,
                    decoration: const InputDecoration(
                      labelText: 'Frequency',
                    ),
                    items: const [
                      'Every day',
                      '5 times a week',
                      '3 times a week',
                      '2 times a week',
                    ].map((value) {
                      return DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() {
                          frequency = value;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 15),
                  
                ],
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
                    if (controller.text.trim().isEmpty) return;

                    setState(() {
                      habits.add(
                        Habit(
                          name: controller.text.trim(),
                          frequency: frequency,
                          days: List.filled(7, false),
                        ),
                      );
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _deleteHabit(int index) {
    setState(() {
      habits.removeAt(index);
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

  


Widget _buildHabitCard(Habit habit, int index, double scale) {
  return Container(
    margin: EdgeInsets.only(bottom: 14 * scale),
    padding: EdgeInsets.all(12 * scale),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15 * scale),
      border: Border.all(
        color: const Color(0xFFDCDCDC),
        width: 0.8,
      ),
    ),
    child: IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Habit information and calendar
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        habit.name,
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
                          _deleteHabit(index);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete habit'),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 12 * scale),

                // Frequency
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Weekly progress',
                        style: TextStyle(
                          fontSize: 9 * scale,
                          color: darkGrey,
                        ),
                      ),
                    ),
                    Flexible(
                      child: Text(
                        habit.frequency,
                        textAlign: TextAlign.right,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9 * scale,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12 * scale),

                // Weekly calendar
                SizedBox(
                  width: 215 * scale,
                  child: Row(
                    children: List.generate(7, (dayIndex) {
                      final isDone = habit.days[dayIndex];

                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              habit.days[dayIndex] = !isDone;
                            });
                          },
                          child: Column(
                            children: [
                              Text(
                                weekdays[dayIndex],
                                style: TextStyle(
                                  fontSize: 9 * scale,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              SizedBox(height: 6 * scale),
                              Container(
                                width: 25 * scale,
                                height: 25 * scale,
                                decoration: BoxDecoration(
                                  color: isDone
                                      ? Colors.black
                                      : const Color(0xFFDADADA),
                                  borderRadius:
                                      BorderRadius.circular(7 * scale),
                                ),
                                alignment: Alignment.center,
                                child: isDone
                                    ? Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 14 * scale,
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
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 10 * scale),

          // Full-height image placeholder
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
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final scale = (constraints.maxWidth / 390)
                .clamp(0.82, 1.15);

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
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Track',
                                  style: TextStyle(
                                    fontSize: 29 * scale,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 4 * scale),
                                Text(
                                  'weekly habits',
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

                      // WEEKLY HABITS CONTAINER
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(13 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAEAEA),
                          borderRadius: BorderRadius.circular(22 * scale),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Weekly Habits',
                                  style: TextStyle(
                                    fontSize: 14 * scale,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: _addHabit,
                                  icon: Icon(
                                    Icons.add,
                                    size: 20 * scale,
                                  ),
                                ),
                                PopupMenuButton<String>(
                                  iconSize: 19 * scale,
                                  onSelected: (value) {
                                    if (value == 'reset') {
                                      setState(() {
                                        for (final habit in habits) {
                                          habit.days =
                                              List.filled(7, false);
                                        }
                                      });
                                    }
                                  },
                                  itemBuilder: (context) => const [
                                    PopupMenuItem(
                                      value: 'reset',
                                      child: Text('Reset progress'),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            SizedBox(height: 7 * scale),

                            if (habits.isEmpty)
                              Padding(
                                padding: EdgeInsets.all(25 * scale),
                                child: const Center(
                                  child: Text(
                                    'No habits yet. Tap + to add one.',
                                  ),
                                ),
                              ),

                            ...List.generate(
                              habits.length,
                              (index) => _buildHabitCard(
                                habits[index],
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
                          'Small steps, better days.',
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
