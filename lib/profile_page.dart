import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(
                  "assets/images/profile.jpg",
                ), // [cite: 181]
              ),
              const SizedBox(height: 15),
              const Text(
                "ahmad zaki muafa", // [cite: 182, 187]
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                "sistem informasi", // [cite: 183, 188]
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const Divider(height: 30),
              const Text(
                "Flutter Developer Beginner", // [cite: 184, 189]
                textAlign: TextAlign.center,
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
