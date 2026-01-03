import 'package:flutter/material.dart';
// 1. Імпортуємо наші компоненти і дані
import '../components/tip_card.dart';
import '../data/health_data.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  bool _drankWater = false;
  bool _eyeExercise = false;
  bool _walked = false;
  bool _noSugar = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Здоров'я та Фокус")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "💪 Корисні поради",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...healthTips.map((tip) {
              return TipCard(
                icon: tip['icon'],
                title: tip['title'],
                description: tip['desc'],
                color: tip['color'],
              );
            }),

            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 10),

            const Text(
              "✅ Трекер на сьогодні",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              child: SwitchListTile(
                title: const Text("Випив норму води (2л)"),
                secondary: const Icon(Icons.local_drink, color: Colors.blue),
                value: _drankWater,
                activeColor: Colors.blue,
                onChanged: (v) => setState(() => _drankWater = v),
              ),
            ),
            Card(
              child: CheckboxListTile(
                title: const Text("Зробив гімнастику для очей"),
                secondary: const Icon(
                  Icons.remove_red_eye,
                  color: Colors.green,
                ),
                value: _eyeExercise,
                activeColor: Colors.green,
                onChanged: (v) => setState(() => _eyeExercise = v!),
              ),
            ),
            Card(
              child: SwitchListTile(
                title: const Text("Прогулянка (10 000 кроків)"),
                secondary: const Icon(
                  Icons.directions_walk,
                  color: Colors.orange,
                ),
                value: _walked,
                activeColor: Colors.orange,
                onChanged: (v) => setState(() => _walked = v),
              ),
            ),
            Card(
              child: CheckboxListTile(
                title: const Text("День без цукру"),
                secondary: const Icon(Icons.no_food, color: Colors.red),
                value: _noSugar,
                activeColor: Colors.red,
                onChanged: (v) => setState(() => _noSugar = v!),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
