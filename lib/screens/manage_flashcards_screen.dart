import 'package:flutter/material.dart';
import 'question_data.dart';

class ManageFlashcardsScreen extends StatefulWidget {
  const ManageFlashcardsScreen({super.key});

  @override
  State<ManageFlashcardsScreen> createState() =>
      _ManageFlashcardsScreenState();
}

class _ManageFlashcardsScreenState extends State<ManageFlashcardsScreen> {

  void _addQuestion() {
    TextEditingController q = TextEditingController();
    TextEditingController a = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Question"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: q, decoration: const InputDecoration(labelText: "Question")),
            TextField(controller: a, decoration: const InputDecoration(labelText: "Answer")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                QuestionData.questions.add({
                  "question": q.text,
                  "answer": a.text,
                });
              });
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _editQuestion(int index) {
    TextEditingController q = TextEditingController(
      text: QuestionData.questions[index]["question"],
    );
    TextEditingController a = TextEditingController(
      text: QuestionData.questions[index]["answer"],
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Question"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: q),
            TextField(controller: a),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                QuestionData.questions[index] = {
                  "question": q.text,
                  "answer": a.text,
                };
              });
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  void _deleteQuestion(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Question?"),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                QuestionData.questions.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Yes"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Flashcards"),
        backgroundColor: Colors.purpleAccent,
      ),

      body: ListView.builder(
        itemCount: QuestionData.questions.length,
        itemBuilder: (context, index) {
          final item = QuestionData.questions[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              // ✅ QUESTION WITH NUMBERING + BOLD
              title: Text(
                "Q${index + 1}: ${item["question"]}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              // ✅ ANSWER LABEL BLACK + ANSWER GREEN
              subtitle: Text(
                "Answer: ${item["answer"]}",
                style: const TextStyle(
                  color: Colors.green, // label black
                ),
              ),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _editQuestion(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteQuestion(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightBlueAccent,
        onPressed: _addQuestion,
        child: const Icon(Icons.add),
      ),
    );
  }
}