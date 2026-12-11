
import 'dart:math' as math;
import 'create_account_screen.dart';
import 'home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'home_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

 


void _handleSignIn() {
  if (_usernameController.text.trim().isEmpty ||
      _passwordController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter username and password'),
      ),
    );
    return;
  }

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const HomeScreen(),
    ),
  );
}

  Widget _buildInputField({
    required String hint,
    required TextEditingController controller,
    required double height,
    required double fontSize,
    bool isPassword = false,
  }) {
    return SizedBox(
      height: height,
      child: TextFormField(
        controller: controller,
        obscureText: isPassword && _obscurePassword,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
        ),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: fontSize,
          ),
          filled: true,
          fillColor: const Color(0xFF080808),
          contentPadding: EdgeInsets.symmetric(
            horizontal: height * 0.48,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide.none,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.grey,
                    size: fontSize + 1,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                )
              : null,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$hint is required';
          }
          return null;
        },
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
            // Responsive dimensions
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

            final scale = (screenWidth / 390).clamp(0.85, 1.15);

            final logoSize = math.min(
              screenWidth * 0.32,
              140.0,
            );

            final panelWidth = math.min(
              screenWidth * 0.84,
              380.0,
            );

            final fieldHeight = 36.0 * scale;
            final fontSize = 13.0 * scale;

            final logoGap = (screenHeight * 0.055)
                .clamp(24.0, 55.0);

            final panelPadding = panelWidth * 0.13;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Center(
                  child: Transform.translate(
                    // Move the complete composition slightly upward
                    offset: Offset(0, -screenHeight * 0.045),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // LOGO
                        Container(
                          width: logoSize,
                          height: logoSize,
                          alignment: Alignment.center,
                          color: const Color(0xFFCAD3DC),
                          child: Text(
                            'Logo place holder',
                            style: TextStyle(
                              fontSize: 11 * scale,
                              color: Colors.black,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),

                        SizedBox(height: logoGap),

                        // LOGIN PANEL
                        Container(
                          width: panelWidth,
                          padding: EdgeInsets.symmetric(
                            horizontal: panelPadding,
                            vertical: 20 * scale,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(
                              17 * scale,
                            ),
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // TITLE
                                Text(
                                  'Login',
                                  style: TextStyle(
                                    fontSize: 40 * scale,
                                    fontWeight: FontWeight.w800,
                                    color: const Color(0xFF111111),
                                    height: 1.2,
                                  ),
                                ),

                                SizedBox(height: 8 * scale),

                                // SUBTITLE
                                Text(
                                  'Log in to DailyMeow',
                                  style: TextStyle(
                                    fontSize: fontSize,
                                    letterSpacing: 1.2 * scale,
                                    color: Colors.black,
                                  ),
                                ),

                                SizedBox(height: 30 * scale),

                                // USERNAME
                                _buildInputField(
                                  hint: 'username',
                                  controller: _usernameController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                ),

                                SizedBox(height: 14 * scale),

                                // PASSWORD
                                _buildInputField(
                                  hint: 'password',
                                  controller: _passwordController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                  isPassword: true,
                                ),

                                SizedBox(height: 5 * scale),

                                // FORGOT PASSWORD
                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Forgot password selected',
                                        ),
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 3 * scale,
                                    ),
                                    child: RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          fontSize: fontSize,
                                          color: Colors.black,
                                        ),
                                        children: const [
                                          TextSpan(
                                            text: 'Forgot password? ',
                                          ),
                                          TextSpan(
                                            text: 'Click here',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(height: 5 * scale),

                                // LOGIN BUTTON
                                SizedBox(
                                  width: double.infinity,
                                  height: fieldHeight,
                                  child: OutlinedButton(
                                    onPressed: _isLoading
                                        ? null
                                        : _handleSignIn,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.black,
                                      side: const BorderSide(
                                        color: Colors.black,
                                        width: 2,
                                      ),
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(50),
                                      ),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child:
                                                CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.black,
                                            ),
                                          )
                                        : Text(
                                            'LOGIN',
                                            style: TextStyle(
                                              fontSize: fontSize,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ),

                                SizedBox(height: 22 * scale),

                                // CREATE ACCOUNT
                                Text(
                                  "Don’t have an account?",
                                  style: TextStyle(
                                    fontSize: 12 * scale,
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.center,
                                ),

                                GestureDetector(
                                  onTap: () {
                                     Navigator.push(
                                     context,
                                      MaterialPageRoute(
                                        builder: (context) => const CreateAccountScreen(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'create a new account',
                                    style: TextStyle(
                                      fontSize: 12 * scale,
                                      color: Colors.black,
                                      decoration:
                                          TextDecoration.underline,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                SizedBox(height: 35 * scale),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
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
