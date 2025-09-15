import 'package:bmi_calculator/widgets.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int age = 20;
  int weight = 60;
  double height = 170;
  String gender = "Female";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI CALCULATOR")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CounterCard(
                  title: "Age",
                  value: age,
                  onIncrement: () => setState(() => age++),
                  onDecrement: () => setState(() => age--),
                ),
                CounterCard(
                  title: "Weight (KG)",
                  value: weight,
                  onIncrement: () => setState(() => weight++),
                  onDecrement: () => setState(() => weight--),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Height slider
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text(
                    "Height (CM)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    height.toStringAsFixed(0),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Slider(
                    value: height,
                    min: 50,
                    max: 300,
                    onChanged: (value) {
                      setState(() => height = value);
                    },
                  ),
                  const Row(
                    children: [Text('50 cm'), Spacer(), Text('300 cm')],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Gender kartları
            Container(
              height: 135,
              width: 333,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Text(
                    'Gender',
                    style: TextStyle(
                      fontSize: 17.6,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  Row(children: [Text('Male'), Spacer(), Text('Female')]),
                ],
              ),
            ),

            const Spacer(),

            // Calculate BMI düyməsi
            SizedBox(
              width: 332,
              height: 75,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff6C63FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(63),
                  ),
                ),
                onPressed: () {
                  double bmi = weight / ((height / 100) * (height / 100));
                  debugPrint("BMI = $bmi");
                },
                child: const Text(
                  "Calculate BMI",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
