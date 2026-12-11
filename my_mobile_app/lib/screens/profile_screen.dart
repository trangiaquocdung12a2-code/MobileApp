import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.diaryEntries = 12,
    this.activeHabits = 4,
    this.collectionItems = 5,
  });

  // Hook these up to your real data later.
  final int diaryEntries;
  final int activeHabits;
  final int collectionItems;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color background = Color(0xFFF4F4F4);
  static const Color containerColor = Color(0xFFEAEAEA);
  static const Color borderColor = Color(0xFFDCDCDC);
  static const Color chipColor = Color(0xFFDADADA);
  static const Color darkGrey = Color(0xFF898989);

  // PROFILE DATA
  String name = 'Loc Pham';
  String username = 'locpham';
  String bio = 'Movies, books and small daily habits.';
  final String memberSince = 'Dec 2026';

  // SETTINGS
  bool notificationsOn = true;
  bool dailyReminderOn = true;
  TimeOfDay reminderTime = const TimeOfDay(hour: 21, minute: 0);

  String get _initials {
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.black,
      ),
    );
  }

  Future<void> _editProfile() async {
    final result = await showDialog<({String name, String username, String bio})>(
      context: context,
      builder: (_) => _EditProfileDialog(
        name: name,
        username: username,
        bio: bio,
      ),
    );

    if (result == null || !mounted) return;

    setState(() {
      name = result.name;
      username = result.username;
      bio = result.bio;
    });
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: reminderTime,
    );

    if (picked == null || !mounted) return;

    setState(() {
      reminderTime = picked;
    });
  }

  void _confirmSignOut() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          title: const Text('Sign out'),
          content: const Text('Are you sure you want to sign out?'),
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
                Navigator.pop(dialogContext);

                // TODO: navigate back to the sign in screen, e.g.
                // Navigator.of(context).pushReplacement(
                //   MaterialPageRoute(builder: (_) => const SignInScreen()),
                // );
                _showMessage('Signed out');
              },
              child: const Text('Sign out'),
            ),
          ],
        );
      },
    );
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

  // PROFILE CARD (avatar, name, bio, edit button)
  Widget _buildProfileCard(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15 * scale),
        border: Border.all(color: borderColor, width: 0.8),
      ),
      child: Column(
        children: [
          // Avatar placeholder (replace with a real photo later)
          Container(
            width: 88 * scale,
            height: 88 * scale,
            decoration: const BoxDecoration(
              color: Color(0xFFCAD3DC),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              _initials,
              style: TextStyle(
                fontSize: 28 * scale,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),

          SizedBox(height: 12 * scale),

          Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20 * scale,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),

          SizedBox(height: 2 * scale),

          Text(
            '@$username',
            style: TextStyle(
              fontSize: 12 * scale,
              color: darkGrey,
            ),
          ),

          if (bio.isNotEmpty) ...[
            SizedBox(height: 10 * scale),
            Text(
              bio,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12 * scale,
                height: 1.4,
                color: Colors.black54,
              ),
            ),
          ],

          SizedBox(height: 16 * scale),

          SizedBox(
            width: double.infinity,
            height: 34 * scale,
            child: OutlinedButton(
              onPressed: _editProfile,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black,
                side: const BorderSide(
                  color: Colors.black,
                  width: 2,
                ),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'EDIT PROFILE',
                style: TextStyle(
                  fontSize: 13 * scale,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(height: 10 * scale),

          Text(
            'Member since $memberSince',
            style: TextStyle(
              fontSize: 9 * scale,
              color: darkGrey,
            ),
          ),
        ],
      ),
    );
  }

  // STATS (entries / habits / items)
  Widget _buildStats(double scale) {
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
          stat('${widget.diaryEntries}', 'Diary entries'),
          divider(),
          stat('${widget.activeHabits}', 'Habits'),
          divider(),
          stat('${widget.collectionItems}', 'Collection'),
        ],
      ),
    );
  }

  Widget _buildSwitch(bool value, ValueChanged<bool> onChanged) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeTrackColor: Colors.black,
      activeThumbColor: Colors.white,
      inactiveTrackColor: chipColor,
      inactiveThumbColor: Colors.white,
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    required double scale,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(bottom: 10 * scale),
        padding: EdgeInsets.symmetric(
          horizontal: 12 * scale,
          vertical: 10 * scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15 * scale),
          border: Border.all(color: borderColor, width: 0.8),
        ),
        child: Row(
          children: [
            Container(
              width: 34 * scale,
              height: 34 * scale,
              decoration: BoxDecoration(
                color: chipColor,
                borderRadius: BorderRadius.circular(10 * scale),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: 18 * scale,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 12 * scale),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14 * scale,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 9 * scale,
                        color: darkGrey,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing,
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
                                  'Profile',
                                  style: TextStyle(
                                    fontSize: 29 * scale,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 4 * scale),
                                Text(
                                  'your account',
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

                      // PROFILE CARD
                      _buildProfileCard(scale),

                      SizedBox(height: 14 * scale),

                      // STATS
                      _buildStats(scale),

                      SizedBox(height: 18 * scale),

                      // SETTINGS CONTAINER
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
                            Padding(
                              padding: EdgeInsets.only(
                                top: 4 * scale,
                                bottom: 12 * scale,
                              ),
                              child: Text(
                                'Settings',
                                style: TextStyle(
                                  fontSize: 14 * scale,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            _buildSettingTile(
                              icon: Icons.notifications_outlined,
                              title: 'Notifications',
                              subtitle: 'Allow app notifications',
                              scale: scale,
                              trailing: _buildSwitch(
                                notificationsOn,
                                (value) {
                                  setState(() {
                                    notificationsOn = value;
                                    if (!value) dailyReminderOn = false;
                                  });
                                },
                              ),
                            ),

                            _buildSettingTile(
                              icon: Icons.alarm_outlined,
                              title: 'Daily reminder',
                              subtitle: 'Remind me to write my diary',
                              scale: scale,
                              trailing: _buildSwitch(
                                dailyReminderOn,
                                (value) {
                                  setState(() {
                                    dailyReminderOn = value;
                                    if (value) notificationsOn = true;
                                  });
                                },
                              ),
                            ),

                            _buildSettingTile(
                              icon: Icons.schedule_outlined,
                              title: 'Reminder time',
                              scale: scale,
                              onTap: dailyReminderOn
                                  ? _pickReminderTime
                                  : null,
                              trailing: Text(
                                reminderTime.format(context),
                                style: TextStyle(
                                  fontSize: 12 * scale,
                                  color: dailyReminderOn
                                      ? Colors.black
                                      : darkGrey,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            _buildSettingTile(
                              icon: Icons.lock_outline,
                              title: 'Change password',
                              scale: scale,
                              onTap: () =>
                                  _showMessage('Change password selected'),
                              trailing: Icon(
                                Icons.chevron_right,
                                size: 20 * scale,
                                color: darkGrey,
                              ),
                            ),

                            _buildSettingTile(
                              icon: Icons.shield_outlined,
                              title: 'Privacy',
                              scale: scale,
                              onTap: () => _showMessage('Privacy selected'),
                              trailing: Icon(
                                Icons.chevron_right,
                                size: 20 * scale,
                                color: darkGrey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 18 * scale),

                      // SIGN OUT BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 34 * scale,
                        child: OutlinedButton(
                          onPressed: _confirmSignOut,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            side: const BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text(
                            'SIGN OUT',
                            style: TextStyle(
                              fontSize: 13 * scale,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 18 * scale),

                      Center(
                        child: Text(
                          'DailyMeow',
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


// Owns its controllers so they are disposed only after the dialog is fully
// gone (disposing them right after showDialog returns causes the
// "_dependents.isEmpty" assertion).
class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({
    required this.name,
    required this.username,
    required this.bio,
  });

  final String name;
  final String username;
  final String bio;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController =
      TextEditingController(text: widget.name);
  late final TextEditingController _usernameController =
      TextEditingController(text: widget.username);
  late final TextEditingController _bioController =
      TextEditingController(text: widget.bio);

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFF4F4F4),
      title: const Text('Edit profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _bioController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Bio'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.black),
          onPressed: () {
            if (_nameController.text.trim().isEmpty ||
                _usernameController.text.trim().isEmpty) {
              return;
            }

            Navigator.pop(context, (
              name: _nameController.text.trim(),
              username: _usernameController.text.trim(),
              bio: _bioController.text.trim(),
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
