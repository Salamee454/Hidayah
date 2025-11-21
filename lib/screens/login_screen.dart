import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:muslim_pro_replica/provider/authentication_provider.dart';

final firebase = FirebaseAuth.instance;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.isLogin = true, this.onToggle});
  final bool isLogin;
  final Function(bool)? onToggle;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formkey = GlobalKey<FormState>();
  var enteredGmail = '';
  var enteredPassword = '';
  var enteredUsername = '';
  var isLogin = true;
  var onToggle = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isLogin = widget.isLogin;
  }

  void toggle(bool loginSelected) {
    print('tapped');
    setState(() {
      isLogin = loginSelected;
      widget.onToggle?.call(isLogin);
      emailController.clear();
      passwordController.clear();
      usernameController.clear();
    });
  }

  void submit() async {
    final isValid = formkey.currentState!.validate();

    if (!isValid) {
      return;
    }
    formkey.currentState!.save();
    final authProvider = Provider.of<AuthenticationProvider>(
      context,
      listen: false,
    );

    await authProvider.submit(
      Useremail: enteredGmail,
      Userpassword: enteredPassword,
      isLogin: isLogin,
    );
    if (authProvider.Errormessage != null) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.Errormessage ?? 'Unknown Error')),
      );
    }
  }

  @override
  void dispose() {
    usernameController;
    emailController;
    passwordController;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthenticationProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Hidayah',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      backgroundColor: Color.fromARGB(255, 255, 249, 242),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  'Welcome User!',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5EEE6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => toggle(true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isLogin ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow:
                                isLogin
                                    ? [
                                      const BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                      ),
                                    ]
                                    : [],
                          ),
                          alignment: Alignment.center,

                          child: Center(child: Text('Login')),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => toggle(false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isLogin ? Colors.transparent : Colors.white,
                          ),
                          child: Center(child: Text('Sign up')),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Card(
                margin: EdgeInsets.all(20),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(19),
                  child: Form(
                    key: formkey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // if (!isLogin) UserImage(),
                        TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          autocorrect: false,
                          textCapitalization: TextCapitalization.none,
                          decoration: InputDecoration(
                            label: Text(
                              'Email Address',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty ||
                                !value.contains('@')) {
                              return 'Please enter a valid email';
                            }

                            return null;
                          },
                          onSaved: (newValue) {
                            enteredGmail = newValue!;
                          },
                        ),
                        if (!isLogin)
                          TextFormField(
                            controller: usernameController,
                            textCapitalization: TextCapitalization.words,
                            autocorrect: false,
                            decoration: InputDecoration(
                              label: Text(
                                'FullName',
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty ||
                                  value.length < 4) {
                                return 'Please enter a valid name(at least four characters)';
                              }
                              return null;
                            },
                            onSaved: (newValue) {
                              enteredUsername = newValue!;
                            },
                          ),
                        TextFormField(
                          controller: passwordController,
                          obscureText: true,
                          autocorrect: false,
                          textCapitalization: TextCapitalization.none,
                          decoration: InputDecoration(
                            label: Text(
                              'Password',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.trim().length < 6 ||
                                value.trim().length > 12) {
                              return 'Password must be between 6-12 characters';
                            }
                            return null;
                          },
                          onSaved: (newValue) {
                            enteredPassword = newValue!;
                          },
                        ),

                        const SizedBox(height: 10),
                        if (provider.isAuthenticating)
                          CircularProgressIndicator(),
                        if (!provider.isAuthenticating)
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                            onPressed: submit,
                            child: Text(
                              isLogin ? 'Login' : 'Sign up',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
