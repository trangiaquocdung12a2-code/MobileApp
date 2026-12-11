
import 'dart:math' as math;
import 'package:my_mobile_app/screens/collection_screen.dart';
import 'package:my_mobile_app/screens/profile_screen.dart';

import 'habit_tracker_screen.dart';
import 'diary_screen.dart';
import 'collection_screen.dart';
import 'profile_screen.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 2;
  int _selectedDay = DateTime.now().weekday;

  final List<bool> _todoCompleted = [false];

  final List<String> _tabs = [
    'Habit Tracker',
    'My Collections',
    'Home',
    'Diary',
    'Profile',
  ];

  final List<IconData> _icons = [
    Icons.hub_outlined,
    Icons.auto_graph_outlined,
    Icons.home_outlined,
    Icons.menu_book_outlined,
    Icons.person_outline,
  ];

  DateTime get _startOfWeek {
    final today = DateTime.now();
    return today.subtract(Duration(days: today.weekday - 1));
  }

  Widget _buildCalendar(double scale) {
    const weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Container(
      height: 76 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFF898989),
        borderRadius: BorderRadius.circular(20 * scale),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 9 * scale,
        vertical: 7 * scale,
      ),
      child: Row(
        children: List.generate(7, (index) {
          final date = _startOfWeek.add(Duration(days: index));
          final dayNumber = date.day;
          final selected = _selectedDay == index + 1;
          final weekend = index >= 5;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedDay = index + 1;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFFBDBDBD)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      weekdays[index],
                      style: TextStyle(
                        color: weekend && !selected
                            ? Colors.red
                            : Colors.white,
                        fontSize: 11 * scale,
                      ),
                    ),
                    SizedBox(height: 6 * scale),
                    Text(
                      '$dayNumber',
                      style: TextStyle(
                        color: weekend && !selected
                            ? Colors.red
                            : Colors.white,
                        fontSize: 11 * scale,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTodoList(double scale) {
    return Container(
      height: 190 * scale,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 14 * scale,
        vertical: 5 * scale,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(19 * scale),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Transform.translate(
            offset: Offset(0, -13 * scale),
            child: Container(
              color: const Color(0xFFF4F4F4),
              padding: EdgeInsets.symmetric(
                horizontal: 5 * scale,
              ),
              child: Text(
                'To-do list',
                style: TextStyle(
                  fontSize: 13 * scale,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(0, -8 * scale),
            child: Row(
              children: [
                SizedBox(
                  width: 32 * scale,
                  height: 30 * scale,
                  child: Checkbox(
                    value: _todoCompleted[0],
                    activeColor: Colors.black,
                    onChanged: (value) {
                      setState(() {
                        _todoCompleted[0] = value ?? false;
                      });
                    },
                  ),
                ),
                SizedBox(width: 5 * scale),
                Text(
                  'To-do 1',
                  style: TextStyle(
                    fontSize: 13 * scale,
                    decoration: _todoCompleted[0]
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherCard(double scale) {
    return Container(
      height: 118 * scale,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF898989),
        borderRadius: BorderRadius.circular(19 * scale),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Icon(
              Icons.cloud,
              color: Colors.white,
              size: 85 * scale,
            ),
          ),
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Temperature',
                  style: TextStyle(
                    fontSize: 13 * scale,
                    letterSpacing: 1,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 17 * scale),
                Text(
                  'Location',
                  style: TextStyle(
                    fontSize: 13 * scale,
                    letterSpacing: 1,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEvents(double scale) {
    return Container(
      height: 190 * scale,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 20 * scale,
        vertical: 12 * scale,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(19 * scale),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Time',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13 * scale,
                    letterSpacing: 1,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Event',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13 * scale,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHomePage(double scale, double width) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.095,
        vertical: 12 * scale,
      ),
      child: Column(
        children: [
          // GREETING AND LOGO
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 25 * scale,
                        color: Colors.black,
                      ),
                      children: const [
                        TextSpan(text: 'Hello, '),
                        TextSpan(
                          text: 'User_name',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8 * scale),
              Container(
                width: 75 * scale,
                height: 75 * scale,
                alignment: Alignment.center,
                color: const Color(0xFFCAD3DC),
                child: Text(
                  'Logo place\nholder',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10 * scale,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 34 * scale),

          // WEEKLY CALENDAR
          _buildCalendar(scale),

          SizedBox(height: 27 * scale),

          // TO-DO LIST
          _buildTodoList(scale),

          SizedBox(height: 21 * scale),

          // WEATHER
          _buildWeatherCard(scale),

          SizedBox(height: 36 * scale),

          // UPCOMING EVENTS
          _buildEvents(scale),

          SizedBox(height: 20 * scale),
        ],
      ),
    );
  }

  Widget _buildPlaceholderPage(double scale) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _icons[_selectedIndex],
            size: 65 * scale,
            color: Colors.black,
          ),
          SizedBox(height: 18 * scale),
          Text(
            _tabs[_selectedIndex],
            style: TextStyle(
              fontSize: 24 * scale,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8 * scale),
          Text(
            'Coming soon',
            style: TextStyle(
              fontSize: 14 * scale,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(double scale) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          11 * scale,
          0,
          11 * scale,
          8 * scale,
        ),
        child: Container(
          height: 43 * scale,
          decoration: BoxDecoration(
            color: const Color(0xFF080808),
            borderRadius: BorderRadius.circular(40),
          ),
          child: Row(
            children: List.generate(5, (index) {
              final selected = _selectedIndex == index;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: selected ? 49 * scale : 43 * scale,
                      height: selected ? 49 * scale : 43 * scale,
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFD0D0D0)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _icons[index],
                        color: selected
                            ? const Color(0xFF222222)
                            : Colors.white,
                        size: 27 * scale,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            final scale = math.min(
              width / 390,
              1.15,
            ).clamp(0.85, 1.15);

            
            if (_selectedIndex == 0) {
              // Habit Tracker
              return const HabitTrackerScreen();

            }
if (_selectedIndex == 0) {
  // Habit Tracker
  return const HabitTrackerScreen();

} else if (_selectedIndex == 1) {
  // Collections
  return const CollectionScreen();

} else if (_selectedIndex == 2) {
  // Home
  return _buildHomePage(scale, width);

} else if (_selectedIndex == 3) {
  // Diary
  return const DiaryScreen();

} else if (_selectedIndex == 4) {
  // Profile
  return const ProfileScreen();

} else {
  // Fallback
  return _buildHomePage(scale, width);
}

          },
        ),
      ),
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          final scale = (constraints.maxWidth / 390)
              .clamp(0.85, 1.15);

          return _buildBottomNavigation(scale);
        },
      ),
    );
  }
}
