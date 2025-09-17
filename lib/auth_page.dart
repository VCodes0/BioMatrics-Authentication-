import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth/error_codes.dart' as auth_error;

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  @override
  void initState() {
    super.initState();
    biomaticAuthentication();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await biomaticAuthentication();
        },
        child: Icon(Icons.fingerprint_outlined),
      ),
      appBar: AppBar(title: Text("Authentication")),
    );
  }
}

Future<bool> biomaticAuthentication() async {
  bool isAuthentication = false;
  final LocalAuthentication auth = LocalAuthentication();
  try {
    final bool isAuthentication = await auth.authenticate(
      localizedReason: 'Please authenticate to show account balance',
      options: const AuthenticationOptions(biometricOnly: true),
    );
  } on PlatformException catch (e) {
    if (e.code == auth_error.notAvailable) {
      // Add handling of no hardware here.
    } else if (e.code == auth_error.notEnrolled) {
      // ...
    } else {
      // ...
    }
  } catch (e) {
    print('e = $e');
  }

  return isAuthentication;
}
