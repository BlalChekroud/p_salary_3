import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';

class ProfFormScreen extends ConsumerStatefulWidget {
  final Prof? prof;
  const ProfFormScreen({super.key, this.prof});

  @override
  ConsumerState<ProfFormScreen> createState() => _ProfFormScreenState();
}

class _ProfFormScreenState extends ConsumerState<ProfFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _usernameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _roleController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(text: widget.prof?.username ?? '');
    _emailController = TextEditingController(text: widget.prof?.email ?? '');
    _passwordController = TextEditingController(text: widget.prof?.password ?? '');
    _roleController = TextEditingController(text: widget.prof?.role ?? 'Teacher');
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final repository = ref.read(repositoryProvider);
      if (widget.prof == null) {
        await repository.addProf(ProfsCompanion(
          username: drift.Value(_usernameController.text),
          email: drift.Value(_emailController.text),
          password: drift.Value(_passwordController.text),
          role: drift.Value(_roleController.text),
        ));
      } else {
        await repository.updateProf(widget.prof!.copyWith(
          username: _usernameController.text,
          email: _emailController.text,
          password: _passwordController.text,
          role: _roleController.text,
          updatedAt: DateTime.now(),
        ));
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    return Scaffold(
      appBar: AppBar(title: Text(widget.prof == null ? '${s.get('add')} ${s.get('professors')}' : '${s.get('edit')} ${s.get('professors')}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(labelText: s.get('username')),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: s.get('email')),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _roleController,
                decoration: InputDecoration(labelText: s.get('role')),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: s.get('password')),
                obscureText: true,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: Text(s.get('save')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
