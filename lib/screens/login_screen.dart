import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sauter/autoroute/app_router.dart';

// import 'package:auto_route/annotations.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FocusNode _focusUsernameNode = FocusNode();
  final FocusNode _focusPasswordNode = FocusNode();
  final _formKey = GlobalKey<FormState>();
  bool _rememberMe = false;
  String selectedLanguage = 'ENGLISH';
  bool obscurePassword = true;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Automatically focus username field when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusUsernameNode.requestFocus();
    });

    _focusPasswordNode.addListener(() {
      if (_focusPasswordNode.hasFocus) {
        // Delay to override Flutter's default select-all behavior
        Future.delayed(Duration(milliseconds: 10), () {
          _passwordController.selection = TextSelection.fromPosition(
            TextPosition(offset: _passwordController.text.length),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _focusUsernameNode.dispose();
    _focusPasswordNode.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      context.pushRoute(const DashboardRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset('assets/images/logo.png', height: 40),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "MEASURE",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                            height: 1.2,
                          ),
                        ),
                        Text(
                          "ONE",

                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
                DropdownButton<String>(
                  value: selectedLanguage,
                  icon: Icon(Icons.keyboard_arrow_down),
                  underline: const SizedBox(),
                  style: TextStyle(color: textColor, fontSize: 14),
                  iconEnabledColor: textColor,
                  onChanged: (String? value) {},
                  items: const [
                    DropdownMenuItem(value: 'ENGLISH', child: Text('ENGLISH')),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                const Spacer(),
                Center(
                  child: Container(
                    width: 380,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 10),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Welcome to Sauter Measure One",
                            style: TextStyle(
                              color: colorScheme.onTertiaryFixed,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Enter your username and password to continue",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            keyboardType: TextInputType.text,
                            focusNode: _focusUsernameNode,
                            controller: _usernameController,
                            // autovalidateMode:
                            //     AutovalidateMode.onUserInteraction,
                            style: TextStyle(color: textColor),
                            cursorColor: textColor,

                            decoration: InputDecoration(
                              hintText: 'User name',
                              hintStyle: TextStyle(
                                color: textColor.withValues(alpha: 0.6),
                              ),
                              suffixIcon: Icon(Icons.search, color: textColor),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: BorderSide(
                                  color: colorScheme.onTertiaryFixed,
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: BorderSide(
                                  color: colorScheme.onTertiaryFixed,
                                  width: 2,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(color: Colors.red),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(color: Colors.red),
                              ),
                            ),
                            textInputAction: TextInputAction.next,
                            onFieldSubmitted: (_) {
                              // Move focus to password field
                              FocusScope.of(
                                context,
                              ).requestFocus(_focusPasswordNode);
                            },

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your username';
                              } else if (value != 'admin') {
                                return 'Please check your username';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            keyboardType: TextInputType.text,
                            focusNode: _focusPasswordNode,
                            controller: _passwordController,
                            obscureText: obscurePassword,
                            // autovalidateMode:
                            //     AutovalidateMode.onUserInteraction,
                            style: TextStyle(color: textColor),
                            cursorColor: textColor,
                            decoration: InputDecoration(
                              hintText: 'Password',
                              hintStyle: TextStyle(
                                color: textColor.withValues(alpha: 0.7),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: textColor,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: BorderSide(
                                  color: colorScheme.onTertiaryFixed,
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: BorderSide(
                                  color: colorScheme.onTertiaryFixed,
                                  width: 2,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(color: Colors.red),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(color: Colors.red),
                              ),
                            ),
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) =>
                                _handleLogin(), //TO enable enter key
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your password';
                              } else if (value != 'admin') {
                                return 'Please check your password';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              Theme(
                                data: theme.copyWith(
                                  unselectedWidgetColor: colorScheme.onSurface
                                      .withValues(alpha: 0.7),
                                ),
                                child: CheckboxTheme(
                                  data: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    side: BorderSide(
                                      color: colorScheme.onTertiaryFixed,
                                      width: 2,
                                    ),
                                    checkColor: WidgetStateProperty.all(
                                      colorScheme.onPrimary,
                                    ),
                                    fillColor:
                                        WidgetStateProperty.resolveWith<Color>(
                                          (states) =>
                                              states.contains(
                                                WidgetState.selected,
                                              )
                                              ? colorScheme.onSurface
                                              : Colors.transparent,
                                        ),
                                  ),
                                  child: Checkbox(
                                    value: _rememberMe,
                                    onChanged: (value) {
                                      setState(() {
                                        _rememberMe = value ?? false;
                                      });
                                    },
                                  ),
                                ),
                              ),
                              Text(
                                'Remember me',
                                style: TextStyle(color: textColor),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.cardColor,
                                foregroundColor: colorScheme.onTertiaryFixed,
                                side: BorderSide(
                                  color: colorScheme.onTertiaryFixed,
                                  width: 2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: _handleLogin,
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 2,
                                  vertical: 10,
                                ),
                                child: Text("Login"),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
