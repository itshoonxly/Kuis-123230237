import 'package:flutter/material.dart';
import 'package:kuis_123230237/screen/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController userC = TextEditingController();
  final TextEditingController passC = TextEditingController();
  bool isLogin = false;

  void _login() {
    if (userC.text.isNotEmpty && passC.text == '237') {
      setState(() {
        isLogin = true;
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(username: userC.text)),
      );
    } else {
      setState(() {
        isLogin = false;
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isLogin ? 'Login Berhasil!' : 'Login Gagal!'),
        backgroundColor: isLogin ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ('Login'),
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            SizedBox(height: 5),
            Text(
              ('Welcome back people! Login untuk download game!'),
              style: TextStyle(fontSize: 14, color: Colors.pink),
            ),
            SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  _usernameField(),
                  SizedBox(height: 20),
                  _passField(),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pinkAccent,
                      foregroundColor: Colors.white,
                      minimumSize: Size(150, 40),
                    ),
                    child: Text('Pencet'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _usernameField() {
    return TextField(
      controller: userC,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Username',
      ),
    );
  }

  Widget _passField() {
    return TextField(
      controller: passC,
      obscureText: true,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Password',
      ),
    );
  }
}
