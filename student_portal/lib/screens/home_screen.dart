import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Студентський Портал"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            tooltip: "Вийти з акаунту",
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school_rounded, size: 100, color: Colors.indigo),
            const SizedBox(height: 20),

            const Text(
              "Вітаємо, Студенте!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Твій персональний помічник у навчанні",
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.list_alt),
                label: const Text("Мої Завдання"),
                onPressed: () => Navigator.pushNamed(context, '/tasks'),
              ),
            ),
            const SizedBox(height: 15),

            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.person),
                label: const Text("Мій Профіль"),
                onPressed: () => Navigator.pushNamed(context, '/profile'),
              ),
            ),
            const SizedBox(height: 15),

            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.favorite),
                label: const Text("Здоров'я"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                ),
                onPressed: () => Navigator.pushNamed(context, '/health'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
