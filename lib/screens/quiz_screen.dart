import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  bool showAnswer = false;

  final List<Map<String, String>> questions = [
    {
      "question": "What is the capital of Pakistan?",
      "answer": "Islamabad"
    },
    {
      "question": "What is 2 + 2?",
      "answer": "4"
    },
    {
      "question": "Which language is used in Flutter?",
      "answer": "Dart"
    },
    {
      "question": "What is the capital of France?",
      "answer": "Paris"
    },
    {
      "question": "How many days are in a week?",
      "answer": "7"
    },
    {
      "question": "What planet do we live on?",
      "answer": "Earth"
    },
    {
      "question": "What is the color of the sky?",
      "answer": "Blue"
    },
    {
      "question": "How many letters are in the English alphabet?",
      "answer": "26"
    },
  ];

  void nextQuestion() {
    setState(() {
      if (index < questions.length - 1) {
        index++;
        showAnswer = false;
      }
    });
  }

  void prevQuestion() {
    setState(() {
      if (index > 0) {
        index--;
        showAnswer = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text("Flashcard Quiz"),
        backgroundColor: Colors.purpleAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Question ${index + 1} / ${questions.length}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // LIGHT PURPLE QUESTION BOX
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Text(
                    "Q${index + 1}: ${questions[index]["question"]}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  if (showAnswer)
                    Text(
                      "Answer: ${questions[index]["answer"]}",
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
              ),
              onPressed: () {
                setState(() {
                  showAnswer = !showAnswer;
                });
              },
              child: Text(
                showAnswer ? "Hide Answer" : "Show Answer",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                  ),
                  onPressed: prevQuestion,
                  child: const Text(
                    "Previous",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                  ),
                  onPressed: nextQuestion,
                  child: const Text(
                    "Next",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

  }
}