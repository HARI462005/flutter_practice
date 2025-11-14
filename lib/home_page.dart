import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({Key? key, this.username = ''}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final display = username.isNotEmpty ? username : 'User';
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text(
              "Welcome, $display!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // back to login (for demo) — use pushReplacement if you want to reset
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const _GoToLogin()),
                );
              },
              child: Text("Logout"),
            )
          ],
        ),
      ),
    );
  }
}

// Small helper widget to go back to LoginPage without importing it here
class _GoToLogin extends StatelessWidget {
  const _GoToLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use Navigator.pushReplacement with MaterialPageRoute to go to LoginPage again.
    // Importing LoginPage here would create circular import, so we use Navigator.popUntil.
    // For simplicity, just restart app by popping until first route.
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          child: Text('Back to Login'),
        ),
      ),
    );
  }
}
