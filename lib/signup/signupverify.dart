import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupDetailScreen extends StatefulWidget {
  const SignupDetailScreen({Key? key}) : super(key: key);
  @override _SignupDetailScreenState createState() => _SignupDetailScreenState();
}

class _SignupDetailScreenState extends State<SignupDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pwd = TextEditingController();
  final _fname = TextEditingController();
  final _lname = TextEditingController();
  String? _dobDay, _dobMonth, _dobYear;
  bool _loading = false;

  Future<void> _createAccount(String email) async {
  if (!_formKey.currentState!.validate()) return;
  setState(() => _loading = true);
  try {
    final cred = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: _pwd.text.trim());
    await cred.user?.updateDisplayName('${_fname.text.trim()} ${_lname.text.trim()}');
    // 🧭 Navigate to login screen
    Navigator.pushReplacementNamed(context, '/login');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account created — please log in')),
    );
  } on FirebaseAuthException catch (e) {
    String msg;
    switch (e.code) {
      case 'weak-password':
        msg = 'Password too weak';
        break;
      case 'email-already-in-use':
        msg = 'Email already in use';
        break;
      case 'invalid-email':
        msg = 'Invalid email format';
        break;
      case 'operation-not-allowed':
        msg = 'Email/password login not enabled';
        break;
      default:
        msg = 'Sign‑up failed: ${e.code}';
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Unexpected error: $e')));
  } finally {
    setState(() => _loading = false);
  }
}

  @override
  Widget build(BuildContext ctx) {
    final email = (ModalRoute.of(ctx)?.settings.arguments as String?)?.trim() ?? '';
    if (email.isEmpty) {
      Future.microtask(() {
        ScaffoldMessenger.of(ctx).showSnackBar(
          const SnackBar(content: Text('Invalid email, please start again')));
        Navigator.pop(ctx);
      });
      return const Scaffold(body: SizedBox.shrink());
    }
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(children: [
              const SizedBox(height: 40),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
                Icon(Icons.check, size: 40), SizedBox(width: 10),
                Icon(Icons.sports_basketball, size: 40),
              ]),
              const SizedBox(height: 20),
              const Text('Now let’s make you a Nike Member.', style: TextStyle(fontSize: 22)),
              const SizedBox(height: 8),
              const Text('We’ve got your email from previous step.', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _pwd,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Password is required';
                  if (v.trim().length < 6) return 'Password too short';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _fname,
                decoration: const InputDecoration(labelText: 'First Name', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'First name required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _lname,
                decoration: const InputDecoration(labelText: 'Surname', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Surname required' : null,
              ),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Day'),
                    items: List.generate(31, (i) => DropdownMenuItem(
                      value: '${i+1}', child: Text('${i+1}'))),
                    onChanged: (v) => setState(() => _dobDay = v),
                    validator: (v) => v==null ? 'Day required' : null,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Month'),
                    items: List.generate(12, (i) => DropdownMenuItem(
                      value: '${i+1}', child: Text('${i+1}'))),
                    onChanged: (v) => setState(() => _dobMonth = v),
                    validator: (v) => v==null ? 'Month required' : null,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Year'),
                    items: List.generate(100, (i) {
                      final y = DateTime.now().year - i;
                      return DropdownMenuItem(value: '$y', child: Text('$y'));
                    }),
                    onChanged: (v) => setState(() => _dobYear = v),
                    validator: (v) => v==null ? 'Year required' : null,
                  ),
                ),
              ]),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : () => _createAccount(email),
                child: _loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Create Account'),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
