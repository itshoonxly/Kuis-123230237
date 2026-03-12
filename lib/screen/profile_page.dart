import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile Page',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(50.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.person),
                Text(
                  '${username}',
                  style: TextStyle(
                    color: Colors.pinkAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 20),
                Text('Nama: Rizky Pratiwi H', style: TextStyle(fontSize: 14)),
                SizedBox(height: 10),
                Text('NIM: 123230237', style: TextStyle(fontSize: 14)),
                SizedBox(height: 10),
                Text('Hobi: Tidur', style: TextStyle(fontSize: 14)),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
