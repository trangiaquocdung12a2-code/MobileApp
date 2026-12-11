
import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _birthController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _selectedGender;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _birthController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _selectBirthDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.black,
              onPrimary: Colors.white,
              surface: Color(0xFFF4F4F4),
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedDate != null) {
      setState(() {
        _birthController.text =
            '${selectedDate.day.toString().padLeft(2, '0')}/'
            '${selectedDate.month.toString().padLeft(2, '0')}/'
            '${selectedDate.year}';
      });
    }
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    required double height,
    required double fontSize,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? togglePassword,
    VoidCallback? onTap,
    bool readOnly = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return SizedBox(
      height: height,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        readOnly: readOnly,
        onTap: onTap,
        style: TextStyle(
          color: Colors.black,
          fontSize: fontSize,
        ),
        cursorColor: Colors.black,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: fontSize,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: height * 0.42,
            vertical: 0,
          ),
          suffixIcon: suffixIcon ??
              (isPassword
                  ? IconButton(
                      onPressed: togglePassword,
                      icon: Icon(
                        obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: fontSize + 1,
                        color: Colors.grey.shade700,
                      ),
                    )
                  : null),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 0.9,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 0.9,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 1.5,
            ),
          ),
        ),
        validator: validator ?? _requiredValidator,
      ),
    );
  }

  Widget _buildGenderDropdown({
    required double height,
    required double fontSize,
  }) {
    return SizedBox(
      height: height,
      child: DropdownButtonFormField<String>(
        value: _selectedGender,
        isExpanded: true,
        icon: const Icon(
          Icons.keyboard_arrow_down,
          color: Colors.black,
        ),
        hint: Text(
          'gender',
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.grey.shade600,
          ),
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: height * 0.42,
            vertical: 0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 0.9,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 0.9,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 1.5,
            ),
          ),
        ),
        items: const [
          DropdownMenuItem(
            value: 'Male',
            child: Text('Male'),
          ),
          DropdownMenuItem(
            value: 'Female',
            child: Text('Female'),
          ),
          DropdownMenuItem(
            value: 'Other',
            child: Text('Other'),
          ),
          DropdownMenuItem(
            value: 'Prefer not to say',
            child: Text('Prefer not to say'),
          ),
        ],
        onChanged: (value) {
          setState(() {
            _selectedGender = value;
          });
        },
        validator: (value) {
          if (value == null) {
            return 'Please select your gender';
          }
          return null;
        },
      ),
    );
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (_passwordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must contain at least 6 characters.'),
        ),
      );
      return;
    }

    if (_passwordController.text !=
        _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match.'),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;

    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration form completed!'),
        backgroundColor: Colors.black,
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
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

            final scale = (screenWidth / 390).clamp(0.85, 1.15);

            final panelWidth = math.min(
              screenWidth * 0.84,
              380.0,
            );

            final fontSize = 13.0 * scale;
            final fieldHeight = 34.0 * scale;
            final panelPadding = panelWidth * 0.12;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Center(
                  child: Transform.translate(
                    offset: Offset(0, -screenHeight * 0.035),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // REGISTRATION PANEL
                        Container(
                          width: panelWidth,
                          padding: EdgeInsets.symmetric(
                            horizontal: panelPadding,
                            vertical: 20 * scale,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 0.9,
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
                                  'Create a new\naccount',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 29 * scale,
                                    fontWeight: FontWeight.w800,
                                    height: 1.05,
                                    color: const Color(0xFF111111),
                                  ),
                                ),

                                SizedBox(height: 21 * scale),

                                // LOGIN LINK
                                Text(
                                  'Already registered?',
                                  style: TextStyle(
                                    fontSize: 12 * scale,
                                    color: Colors.black,
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text(
                                    'Log in here',
                                    style: TextStyle(
                                      fontSize: 12 * scale,
                                      color: Colors.black,
                                      decoration:
                                          TextDecoration.underline,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                SizedBox(height: 27 * scale),

                                // FIRST NAME
                                _buildTextField(
                                  hint: 'first name',
                                  controller: _firstNameController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                ),

                                SizedBox(height: 15 * scale),

                                // LAST NAME
                                _buildTextField(
                                  hint: 'last name',
                                  controller: _lastNameController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                ),

                                SizedBox(height: 15 * scale),

                                // BIRTH DATE
                                _buildTextField(
                                  hint: 'birth',
                                  controller: _birthController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                  readOnly: true,
                                  onTap: _selectBirthDate,
                                  suffixIcon: Icon(
                                    Icons.calendar_month_outlined,
                                    size: fontSize,
                                    color: Colors.grey.shade700,
                                  ),
                                ),

                                SizedBox(height: 15 * scale),

                                // GENDER
                                _buildGenderDropdown(
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                ),

                                SizedBox(height: 15 * scale),

                                // EMAIL
                                _buildTextField(
                                  hint: 'email',
                                  controller: _emailController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                  keyboardType:
                                      TextInputType.emailAddress,
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().isEmpty) {
                                      return 'Email is required';
                                    }
                                    if (!RegExp(
                                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                                    ).hasMatch(value.trim())) {
                                      return 'Enter a valid email';
                                    }
                                    return null;
                                  },
                                ),

                                SizedBox(height: 15 * scale),

                                // PASSWORD
                                _buildTextField(
                                  hint: 'password',
                                  controller: _passwordController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                  isPassword: true,
                                  obscureText: _obscurePassword,
                                  togglePassword: () {
                                    setState(() {
                                      _obscurePassword =
                                          !_obscurePassword;
                                    });
                                  },
                                ),

                                SizedBox(height: 15 * scale),

                                // CONFIRM PASSWORD
                                _buildTextField(
                                  hint: 'confirm password',
                                  controller:
                                      _confirmPasswordController,
                                  height: fieldHeight,
                                  fontSize: fontSize,
                                  isPassword: true,
                                  obscureText:
                                      _obscureConfirmPassword,
                                  togglePassword: () {
                                    setState(() {
                                      _obscureConfirmPassword =
                                          !_obscureConfirmPassword;
                                    });
                                  },
                                  validator: (value) {
                                    if (value == null ||
                                        value.isEmpty) {
                                      return 'Please confirm your password';
                                    }
                                    if (value !=
                                        _passwordController.text) {
                                      return 'Passwords do not match';
                                    }
                                    return null;
                                  },
                                ),

                                SizedBox(height: 40 * scale),

                                // REGISTER BUTTON
                                SizedBox(
                                  width: double.infinity,
                                  height: fieldHeight,
                                  child: FilledButton(
                                    onPressed: _isLoading
                                        ? null
                                        : _handleRegister,
                                    style: FilledButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFF080808),
                                      foregroundColor: Colors.white,
                                      disabledBackgroundColor:
                                          Colors.black54,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(40),
                                      ),
                                    ),
                                    child: _isLoading
                                        ? SizedBox(
                                            width: 17 * scale,
                                            height: 17 * scale,
                                            child:
                                                const CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Text(
                                            'REGISTER',
                                            style: TextStyle(
                                              fontSize: fontSize,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ),

                                SizedBox(height: 21 * scale),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: 19 * scale),

                        // FOOTER BRANDING
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 16 * scale,
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                ),
                                children: const [
                                  TextSpan(
                                    text: 'Daily',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' Meow',
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 25 * scale),

                            Container(
                              width: 88 * scale,
                              height: 88 * scale,
                              alignment: Alignment.center,
                              color: const Color(0xFFCAD3DC),
                              child: Text(
                                'Logo place\nholder',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 10 * scale,
                                  color: Colors.black,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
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
