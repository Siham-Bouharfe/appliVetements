import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'login_page.dart';
class AuthGate extends StatelessWidget {
  const AuthGate({super.key, required this.authenticatedHomeBuilder});

  final Widget Function(User user) authenticatedHomeBuilder;

  @override
  Widget build(BuildContext context) {
    // Le flux reagit automatiquement a la connexion et a la deconnexion.
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user == null) return const LoginPage();
        return authenticatedHomeBuilder(user);
      },
    );
  }
}
