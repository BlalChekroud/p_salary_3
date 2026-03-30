import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/presentation/home_screen.dart';
import 'package:p_salary_3/presentation/register_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    _checkRememberMe();
  }

  void _checkRememberMe() async {
    final prefs = ref.read(sharedPreferencesProvider);
    final savedEmail = prefs.getString('saved_email');
    final savedPassword = prefs.getString('saved_password');
    if (savedEmail != null && savedPassword != null) {
      _emailController.text = savedEmail;
      _passwordController.text = savedPassword;
      setState(() => _rememberMe = true);
    }
  }

  void _login() async {
    final s = ref.read(sProvider);
    final prefs = ref.read(sharedPreferencesProvider);
    final prof = await ref.read(repositoryProvider).db.getProfByEmail(_emailController.text);
    
    if (prof != null && prof.password == _passwordController.text) {
      if (_rememberMe) {
        prefs.setString('saved_email', _emailController.text);
        prefs.setString('saved_password', _passwordController.text);
      } else {
        prefs.remove('saved_email');
        prefs.remove('saved_password');
      }

      ref.read(loggedInProfProvider.notifier).state = prof;
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.get('invalid_login'))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    return Scaffold(
      appBar: AppBar(title: Text(s.get('login'))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 100,
                  height: 100,
                  errorBuilder: (_, __, ___) => const Icon(Icons.calculate, size: 80, color: Colors.teal),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: s.get('email')),
              ),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: s.get('password')),
                obscureText: true,
              ),
              CheckboxListTile(
                title: Text(s.get('remember_me')),
                value: _rememberMe,
                onChanged: (v) => setState(() => _rememberMe = v ?? false),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 10),
              ElevatedButton(onPressed: _login, child: Text(s.get('login'))),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                child: Text(s.get('register')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
