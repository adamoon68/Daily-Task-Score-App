import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}
// State class for Homepage
class _HomepageState extends State<Homepage> {
  // Audio players for feedback
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Controllers for user input
  final TextEditingController _completedController = TextEditingController();
  final TextEditingController _totalController = TextEditingController();

  double _score = 0.0; 
  String _message = "Enter tasks to see your score"; 


  void _calculateScore() {
    setState(() { 
      double completed = double.tryParse(_completedController.text) ?? 0; // Default to 0 if parsing fails
      double total = double.tryParse(_totalController.text) ?? 1; // Avoid div by zero 

      if (total > 0) {
        _score = (completed / total) * 100;
        
        // Logic for feedback
        if (_score >= 80) {
          _message = "Excellent Productivity";
          _audioPlayer.play(AssetSource('audio/success.wav')); 
        } else if (_score >= 50) {
          _message = "Average Effort.";
          _audioPlayer.play(AssetSource('audio/notify.wav')); 
        } else {
          _message = "Poor Productivity";
          _audioPlayer.play(AssetSource('audio/fail.wav')); 
        }
      }
    });
  }
// UI Build Method
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daily Task Score'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image Integration
            Image.asset("assets/image/dtsa.png", width: 560, height: 200),
            
            const SizedBox(height: 30),
            
            // Output Display
            Text(
              "Score: ${_score.toStringAsFixed(1)}%",
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
              _message, style: const TextStyle(fontSize: 18, color: Colors.grey)
              ),

            const Divider(height: 40, thickness: 2),

            // Input Fields
            TextField(
              controller: _completedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Tasks Completed",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _totalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Total Tasks Assigned",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            // Trigger Button
            ElevatedButton(
              onPressed: _calculateScore,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              child: const Text("Calculate Score", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}