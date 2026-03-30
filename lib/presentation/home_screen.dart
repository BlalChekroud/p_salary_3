import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/presentation/prof_list_screen.dart';
import 'package:p_salary_3/presentation/etablissement_list_screen.dart';
import 'package:p_salary_3/presentation/matiere_list_screen.dart';
import 'package:p_salary_3/presentation/contrat_list_screen.dart';
import 'package:p_salary_3/presentation/report_screen.dart';
import 'package:p_salary_3/presentation/student_list_screen.dart';
import 'package:p_salary_3/presentation/login_screen.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/providers/providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 3; // Index for ContratListScreen

  final List<Widget> _screens = [
    const ProfListScreen(),
    const EtablissementListScreen(),
    const MatiereListScreen(),
    const ContratListScreen(),
    const ReportScreen(),
    const StudentListScreen(),
  ];

  void _showChangePasswordDialog(BuildContext context) {
    final s = ref.read(sProvider);
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.get('change_password')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: oldPasswordController,
              decoration: InputDecoration(labelText: s.get('old_password')),
              obscureText: true,
            ),
            TextField(
              controller: newPasswordController,
              decoration: InputDecoration(labelText: s.get('new_password')),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.get('cancel'))),
          TextButton(
            onPressed: () async {
              final prof = ref.read(loggedInProfProvider);
              if (prof != null && prof.password == oldPasswordController.text) {
                final updatedProf = prof.copyWith(password: newPasswordController.text);
                await ref.read(repositoryProvider).db.updateProf(updatedProf);
                ref.read(loggedInProfProvider.notifier).state = updatedProf;
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.get('password_changed'))));
                }
              } else {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.get('wrong_old_password'))));
                }
              }
            },
            child: Text(s.get('save')),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'PS - Salary Manager',
      applicationVersion: '1.0.0',
      applicationIcon: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset('assets/images/logo.png', width: 50, height: 50, 
          errorBuilder: (_,__,___) => const Icon(Icons.calculate, size: 50)),
      ),
      children: [
        const Text('Developer: BCB'),
        const Text('Email: bilal2014univ@gmail.com'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    final themeMode = ref.watch(themeProvider);
    final loggedInProf = ref.watch(loggedInProfProvider);

    return Scaffold(
      appBar: AppBar(
        title: InkWell(
          onTap: () => _showChangePasswordDialog(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.asset('assets/images/logo.png', width: 24, height: 24, 
                      errorBuilder: (_,__,___) => const Icon(Icons.calculate, size: 24)),
                  ),
                  const SizedBox(width: 8),
                  Text(s.get('app_title'), style: const TextStyle(fontSize: 18)),
                ],
              ),
              if (loggedInProf != null)
                Text(
                  '${loggedInProf.username} (${s.get('edit')})',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.blue),
                ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showAboutDialog(context),
          ),
          IconButton(
            icon: Icon(themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => ref.read(themeProvider.notifier).toggleTheme(themeMode != ThemeMode.dark),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (lang) => ref.read(localeProvider.notifier).setLocale(lang),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'en', child: Text('English')),
              const PopupMenuItem(value: 'fr', child: Text('Français')),
              const PopupMenuItem(value: 'ar', child: Text('العربية')),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(loggedInProfProvider.notifier).state = null;
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: s.get('professors')),
          BottomNavigationBarItem(icon: const Icon(Icons.school), label: s.get('etablissements')),
          BottomNavigationBarItem(icon: const Icon(Icons.book), label: s.get('matieres')),
          BottomNavigationBarItem(icon: const Icon(Icons.assignment), label: s.get('contrats')),
          BottomNavigationBarItem(icon: const Icon(Icons.bar_chart), label: s.get('monthly_report')),
          BottomNavigationBarItem(icon: const Icon(Icons.group), label: s.get('students')),
        ],
      ),
    );
  }
}
