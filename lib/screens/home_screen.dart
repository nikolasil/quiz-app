import 'package:flutter/material.dart';
import 'quiz_screen.dart';
import 'statistics_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Multiple Choice Quiz"),
        backgroundColor: Colors.blueAccent, // Custom app bar color
        elevation: 4.0, // Adding shadow for better separation
      ),
      body: Container(
        // Removed blue gradient, now using a neutral background color
        decoration: BoxDecoration(
          color: Colors.white, // Solid white background color
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to the Quiz App!',
                  style: TextStyle(
                    fontSize: 34.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // Dark text for better contrast
                    letterSpacing: 2.0,
                    shadows: [
                      Shadow(
                        blurRadius: 5.0,
                        color: Colors.black.withOpacity(0.5),
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 50.0),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizScreen(),
                      ),
                    );
                  },
                  icon: Icon(Icons.quiz, size: 30),
                  label: Text(
                    "Start Quiz",
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Button color
                    padding:
                        EdgeInsets.symmetric(vertical: 18.0, horizontal: 50.0),
                    textStyle:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 6.0, // Add shadow for 3D effect
                    shadowColor: Colors.green.withOpacity(0.4),
                  ),
                ),
                SizedBox(height: 30.0),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StatisticsScreen(),
                      ),
                    );
                  },
                  icon: Icon(Icons.bar_chart, size: 30),
                  label: Text(
                    "Statistics",
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange, // Button color
                    padding:
                        EdgeInsets.symmetric(vertical: 18.0, horizontal: 50.0),
                    textStyle:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 6.0, // Add shadow for 3D effect
                    shadowColor: Colors.orange.withOpacity(0.4),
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
