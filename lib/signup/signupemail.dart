// import 'package:flutter/material.dart';

// class SignupEmailInputScreen extends StatelessWidget {
//   const SignupEmailInputScreen({super.key});
//   @override
//   Widget build(BuildContext ctx) {
//     final controller = TextEditingController();
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
//           Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
//             Icon(Icons.check, size: 40), SizedBox(width: 10),
//             Icon(Icons.sports_basketball, size: 40),
//           ]),
//           const SizedBox(height: 40),
//           const Text(
//             'Enter your email to join us or sign in.',
//             style: TextStyle(fontSize: 20),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 20),
//           TextField(
//             controller: controller,
//             decoration: const InputDecoration(
//               labelText: 'Email',
//               border: OutlineInputBorder(),
//             ),
//             keyboardType: TextInputType.emailAddress,
//             onSubmitted: (_) {
//               final email = controller.text.trim();
//               if (email.isNotEmpty) Navigator.pushNamed(ctx, '/signuplogin', arguments: email);
//             },
//           ),
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () {
//               final email = controller.text.trim();
//               if (email.isNotEmpty) Navigator.pushNamed(ctx, '/signuplogin', arguments: email);
//             },
//             child: const Text('Continue'),
//           ),
//         ]),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

class SignupEmailInputScreen extends StatefulWidget {
  const SignupEmailInputScreen({Key? key}) : super(key: key);
  @override
  State<SignupEmailInputScreen> createState() => _SignupEmailInputScreenState();
}

class _SignupEmailInputScreenState extends State<SignupEmailInputScreen> {
  final controller = TextEditingController();
  String selectedCountry = 'India';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 140),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  Icon(Icons.check, size: 40),
                  SizedBox(width: 8),
                  Icon(Icons.sports_basketball, size: 40),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                'Enter your email to join us or sign in.',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 26),
              GestureDetector(
                onTap: () {
                  showCountryPicker(
                    context: ctx,
                    countryListTheme: const CountryListThemeData(
                      backgroundColor: Colors.white,
                    ),
                    onSelect: (country) {
                      setState(() => selectedCountry = country.name);
                    },
                  );
                },
                child: Row(
                  children: [
                    Text(selectedCountry, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    const Text('Change',
                        style:
                            TextStyle(fontSize: 16, color: Colors.blue)),
                  ],
                ),
              ),
              const SizedBox(height: 46),
              Theme(
                data: Theme.of(ctx).copyWith(
                  textSelectionTheme: const TextSelectionThemeData(
                    cursorColor: Colors.black,
                    selectionColor: Colors.black26,
                    selectionHandleColor: Colors.black,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2))
                    ],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: TextField(
                    controller: controller,
                    cursorColor: Colors.black,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email*',
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              const Text(
                'By continuing, I agree to Nike’s Privacy Policy and Terms of Use.',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFFD3D3D3),
                ),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 30),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () {
                    final email = controller.text.trim();
                    if (email.isNotEmpty) {
                      Navigator.pushNamed(ctx, '/signuplogin',
                          arguments: email);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B003E),
                    fixedSize: const Size(120, 44),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    elevation: 4,
                    shadowColor: Colors.black45,
                  ),
                  child: const Text('Continue',
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 34),
              Row(children: const [
                Expanded(child: Divider(color: Colors.grey)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('or continue with',
                      style: TextStyle(color: Colors.grey)),
                ),
                Expanded(child: Divider(color: Colors.grey)),
              ]),
              const SizedBox(height: 76),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.g_mobiledata, color: Color.fromARGB(255, 230, 33, 33), size: 30),
                  SizedBox(width: 102),
                  Icon(Icons.facebook, color: Colors.blue, size: 30),
                  SizedBox(width: 102),
                  Icon(Icons.apple, color: Colors.black, size: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
