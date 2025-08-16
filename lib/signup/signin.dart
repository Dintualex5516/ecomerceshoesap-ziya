// // import 'package:flutter/material.dart';
// // import 'package:email_validator/email_validator.dart';
// // import 'package:firebase_auth/firebase_auth.dart';

// // class SignInScreen extends StatefulWidget {
// //   const SignInScreen({super.key});
// //   @override State<SignInScreen> createState() => _SignInScreenState();
// // }

// // class _SignInScreenState extends State<SignInScreen> {
// //   bool _stepEmail = true, _emailValid = false, _loading = false;
// //   final _email = TextEditingController();
// //   final _pwd = TextEditingController();

// //   void _onEmailChange(String v) =>
// //       setState(() => _emailValid = EmailValidator.validate(v));

// //   Future<void> _onContinue() async {
// //     if (!_emailValid) return;
// //     setState(() => _stepEmail = false);
// //   }

// //   Future<void> _onLogin() async {
// //     if (_pwd.text.isEmpty) return;
// //     setState(() => _loading = true);
// //     try {
// //       await FirebaseAuth.instance.signInWithEmailAndPassword(
// //         email: _email.text.trim(),
// //         password: _pwd.text,
// //       );
// //       Navigator.pushReplacementNamed(context, '/getstarted');
// //     } on FirebaseAuthException catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text('Login failed: ${e.code}')));
// //     } finally {
// //       setState(() => _loading = false);
// //     }
// //   }

// //   @override Widget build(BuildContext ctx) => Scaffold(
// //     body: SafeArea(
// //       child: Padding(
// //         padding: const EdgeInsets.all(24),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.stretch,
// //           children: [
// //             const SizedBox(height: 40),
// //             Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
// //               Icon(Icons.check, size: 40), SizedBox(width: 10),
// //               Icon(Icons.sports_basketball, size: 40),
// //             ]),
// //             const SizedBox(height: 30),
// //             Text(
// //               _stepEmail ? 'Sign in with email' : 'Enter your password',
// //               style: const TextStyle(fontSize: 22),
// //               textAlign: TextAlign.center,
// //             ),
// //             const SizedBox(height: 8),
// //             if (_stepEmail)
// //               const Text(
// //                 'Maecenas a quam a elit porta hendrerit id elementum massa.',
// //                 style: TextStyle(fontSize: 14),
// //                 textAlign: TextAlign.center,
// //               ),
// //             const SizedBox(height: 24),
// //             if (_stepEmail)
// //               TextField(
// //                 controller: _email,
// //                 keyboardType: TextInputType.emailAddress,
// //                 decoration: InputDecoration(
// //                   labelText: 'Email',
// //                   prefixIcon: const Icon(Icons.email_outlined),
// //                   suffixIcon:
// //                       _emailValid ? const Icon(Icons.check, color: Colors.green) : null,
// //                   border: const OutlineInputBorder(),
// //                 ),
// //                 onChanged: _onEmailChange,
// //               )
// //             else
// //               TextField(
// //                 controller: _pwd,
// //                 obscureText: true,
// //                 decoration: const InputDecoration(
// //                   labelText: 'Password',
// //                   prefixIcon: Icon(Icons.lock_outline),
// //                   border: OutlineInputBorder(),
// //                 ),
// //               ),
// //             const SizedBox(height: 24),
// //             ElevatedButton(
// //               onPressed: _loading
// //                   ? null
// //                   : (_stepEmail ? _onContinue : _onLogin),
// //               child: _loading
// //                   ? const CircularProgressIndicator(color: Colors.white)
// //                   : Text(_stepEmail ? 'Continue' : 'Login'),
// //             ),
// //             const SizedBox(height: 16),
// //             if (_stepEmail)
// //               Center(
// //                 child: TextButton(
// //                   onPressed: () => Navigator.pushNamed(context, '/signup'),
// //                   child: const Text('Sign Up'),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     ),
// //   );
// // }




// import 'package:flutter/material.dart';
// import 'package:email_validator/email_validator.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:simple_icons/simple_icons.dart';

// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});
//   @override State<SignInScreen> createState() => _SignInScreenState();
// }

// class _SignInScreenState extends State<SignInScreen> {
//   bool _stepEmail = true, _emailValid = false, _loading = false;
//   final _email = TextEditingController();
//   final _pwd = TextEditingController();

//   void _onEmailChange(String v) =>
//       setState(() => _emailValid = EmailValidator.validate(v.trim()));

//   Future<void> _onContinue() async {
//     if (!_emailValid) return;
//     setState(() => _stepEmail = false);
//   }

//   Future<void> _onLogin() async {
//     final email = _email.text.trim(), password = _pwd.text;
//     if (email.isEmpty || password.isEmpty) return;
//     setState(() => _loading = true);
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
//       Navigator.pushReplacementNamed(context, '/getstarted');
//     } on FirebaseAuthException catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Login failed: ${e.code}')));
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   @override void dispose() {
//     _email.dispose();
//     _pwd.dispose();
//     super.dispose();
//   }

//   Widget _dividerWithText() => Row(
//     children: const [
//       Expanded(child: Divider(color: Colors.grey)),
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: 12),
//         child: Text('or continue with', style: TextStyle(color: Colors.grey)),
//       ),
//       Expanded(child: Divider(color: Colors.grey)),
//     ],
//   );

//   Widget _socialIconButton(IconData icon, Color color) {
//     return InkWell(
//       onTap: () {},
//       child: Icon(icon, color: color, size: 26),
//     );
//   }

//   @override
//   Widget build(BuildContext ctx) {
//     final tick = _emailValid
//         ? Container(
//             decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
//             padding: const EdgeInsets.all(6),
//             child: const Icon(Icons.check, color: Colors.white),
//           )
//         : null;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
//             const SizedBox(height: 100),
//             Row(mainAxisAlignment: MainAxisAlignment.start, children: const [
//               Icon(Icons.check, size: 40),
//               SizedBox(width: 8),
//               Icon(Icons.sports_basketball, size: 40),
//             ]),
//             const SizedBox(height: 40),
//             const Text(
//               'Sign in with email',
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               'Maecenas a quam a elit porta hendrerit id elementum massa.',
//               style: TextStyle(fontSize: 14, color: Colors.grey),
//             ),
//             const SizedBox(height: 45),
//             if (_stepEmail)
//               TextField(
//                 controller: _email,
//                 keyboardType: TextInputType.emailAddress,
//                 decoration: InputDecoration(
//                   labelText: 'Email',
//                   prefixIcon: const Icon(Icons.email_outlined),
//                   suffixIcon: tick,
//                   filled: true,
//                   fillColor: Colors.white,
//                   border: const OutlineInputBorder(),
//                 ),
//                 onChanged: _onEmailChange,
//               )
//             else
//               TextField(
//                 controller: _pwd,
//                 obscureText: true,
//                 decoration: const InputDecoration(
//                   labelText: 'Password',
//                   prefixIcon: Icon(Icons.lock_outline),
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//             const SizedBox(height: 54),
//             ElevatedButton(
//   onPressed: _loading ? null : (_stepEmail ? _onContinue : _onLogin),
//   style: ElevatedButton.styleFrom(
//     backgroundColor: Colors.deepPurple[900],
//     fixedSize: const Size.fromHeight(44),       // Desired minimal height
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(6.0), // Small radius for sharper corners
//     ),
//     padding: EdgeInsets.zero,
//     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//   ),
//   child: _loading
//       ? const SizedBox(
//           width: 20,
//           height: 20,
//           child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
//         )
//       : Text(
//           _stepEmail ? 'Continue' : 'Login',
//           style: const TextStyle(color: Colors.white, fontSize: 16),
//         ),
// ),

//             const SizedBox(height: 64),
//             _dividerWithText(),
//             const SizedBox(height: 46),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _socialIconButton(SimpleIcons.google, const Color.fromARGB(255, 21, 185, 56)),
//                 const SizedBox(width: 102),
//                 _socialIconButton(SimpleIcons.facebook, const Color(0xFF1877F2)),
//                 const SizedBox(width: 102),
//                 _socialIconButton(SimpleIcons.apple, Colors.black),
//               ],
//             ),
//             const SizedBox(height: 54),
//             const Text(
//               'Nam id elementum risus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer luctus ipsum sapien ullamcorper congue.',
//               style: TextStyle(fontSize: 12, color: Colors.grey),
//               textAlign: TextAlign.center,
//             ),
//           ]),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:simple_icons/simple_icons.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _stepEmail = true, _emailValid = false, _loading = false;
  final _email = TextEditingController();
  final _pwd = TextEditingController();

  void _onEmailChange(String v) =>
      setState(() => _emailValid = EmailValidator.validate(v.trim()));

  Future<void> _onContinue() async {
    if (!_emailValid) return;
    setState(() => _stepEmail = false);
  }

  Future<void> _onLogin() async {
    final email = _email.text.trim(), password = _pwd.text;
    if (email.isEmpty || password.isEmpty) return;
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email, password: password);
      Navigator.pushReplacementNamed(context, '/getstarted');
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed: ${e.code}')));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override void dispose() {
    _email.dispose();
    _pwd.dispose();
    super.dispose();
  }

  Widget _dividerWithText() => Row(
    children: const [
      Expanded(child: Divider(color: Colors.grey)),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Text('or continue with', style: TextStyle(color: Colors.grey)),
      ),
      Expanded(child: Divider(color: Colors.grey)),
    ],
  );

  Widget _socialIconButton(IconData icon, Color color) {
    return InkWell(
      onTap: () {},
      child: Icon(icon, color: color, size: 26),
    );
  }

  @override
  Widget build(BuildContext ctx) {
    final tick = _emailValid
        ? Container(
            decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
            padding: const EdgeInsets.all(6),
            child: const Icon(Icons.check, color: Colors.white),
          )
        : null;

    BoxDecoration fieldDecoration = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(4),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const SizedBox(height: 100),
              Row(mainAxisAlignment: MainAxisAlignment.start, children: const [
                Icon(Icons.check, size: 40),
                SizedBox(width: 8),
                Icon(Icons.sports_basketball, size: 40),
              ]),
              const SizedBox(height: 40),
              const Text(
                'Sign in with email',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Maecenas a quam a elit porta hendrerit id elementum massa.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 45),
              Container(
                decoration: fieldDecoration,
                child: TextField(
                  controller: _stepEmail ? _email : _pwd,
                  keyboardType: _stepEmail ? TextInputType.emailAddress : null,
                  obscureText: !_stepEmail,
                  cursorColor: Colors.black,
                  selectionControls: MaterialTextSelectionControls(),
                  decoration: InputDecoration(
                    labelText: _stepEmail ? 'Email' : 'Password',
                    prefixIcon: Icon(_stepEmail
                        ? Icons.email_outlined
                        : Icons.lock_outline),
                    suffixIcon: _stepEmail ? tick : null,
                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                  onChanged: _stepEmail ? _onEmailChange : null,
                ),
              ),
              const SizedBox(height: 54),
              ElevatedButton(
                onPressed: _loading ? null : (_stepEmail ? _onContinue : _onLogin),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple[900],
                  fixedSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shadowColor: Colors.black45,
                  elevation: 4,
                ),
                child: _loading
                    ? const SizedBox(
                        width: 20, height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : Text(
                        _stepEmail ? 'Continue' : 'Login',
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
              ),

              const SizedBox(height: 20),
    Align(
      alignment: Alignment.centerRight,
      child: Row(
        children: [
          SizedBox(width: 100),
          Text("Don't have an account? "),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/signup'),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              " Sign Up",
              style: TextStyle(color: Colors.blue, fontSize: 14),
            ),
          ),
        ],
      ),
    ),
              const SizedBox(height: 44),
              _dividerWithText(),
              const SizedBox(height: 46),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialIconButton(SimpleIcons.google, const Color.fromARGB(255, 179, 40, 31)),
                  const SizedBox(width: 102),
                  _socialIconButton(SimpleIcons.facebook, const Color(0xFF1877F2)),
                  const SizedBox(width: 102),
                  _socialIconButton(SimpleIcons.apple, Colors.black),
                ],
              ),
              const SizedBox(height: 54),
              const Text(
                'Nam id elementum risus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer luctus ipsum sapien ullamcorper congue.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
