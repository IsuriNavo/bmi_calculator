import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  double height = 170;
  double weight = 70;
  double bmi = 0;
  String category = "";
  Color resultColor = Colors.white;

  void calculateBMI() {
    double heightInMeter = height / 100;
    double result = weight / (heightInMeter * heightInMeter);

    setState(() {
      bmi = result;

      if (bmi < 18.5) {
        category = "Underweight";
        resultColor = Colors.orange;
      } else if (bmi < 24.9) {
        category = "Normal";
        resultColor = Colors.green;
      } else if (bmi < 29.9) {
        category = "Overweight";
        resultColor = Colors.deepOrange;
      } else {
        category = "Obese";
        resultColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "BMI Calculator 💙",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),

                /// Card Section
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Height
                        Text(
                          "Height: ${height.toInt()} cm",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Slider(
                          min: 100,
                          max: 220,
                          value: height,
                          activeColor: Colors.blue,
                          onChanged: (value) {
                            setState(() {
                              height = value;
                            });
                          },
                        ),

                        const SizedBox(height: 20),

                        /// Weight
                        Text(
                          "Weight: ${weight.toInt()} kg",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Slider(
                          min: 30,
                          max: 150,
                          value: weight,
                          activeColor: Colors.blue,
                          onChanged: (value) {
                            setState(() {
                              weight = value;
                            });
                          },
                        ),

                        const SizedBox(height: 30),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 40, vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: calculateBMI,
                          child: const Text(
                            "Calculate",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),

                        const SizedBox(height: 30),

                        /// Result
                        Text(
                          bmi == 0
                              ? "Your BMI will appear here"
                              : "BMI: ${bmi.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: resultColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          category,
                          style: TextStyle(
                            fontSize: 20,
                            color: resultColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
