import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _questionController = TextEditingController();
  final TextEditingController _option1Controller = TextEditingController();
  final TextEditingController _option2Controller = TextEditingController();
  final TextEditingController _option3Controller = TextEditingController();
  final TextEditingController _option4Controller = TextEditingController();
  int _correctOptionIndex = 0; // 0-3
  String _selectedCategory = 'Science'; // Default category
  bool _isLoading = false;

  final List<String> _categories = [
    'General Knowledge',
    'Science',
    'Mathematics',
    'History',
    'Geography',
    'Sports',
    'Technology',
    'Entertainment'
  ];

  Future<void> _addQuestion() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final questionData = {
        'question': _questionController.text.trim(),
        'options': [
          _option1Controller.text.trim(),
          _option2Controller.text.trim(),
          _option3Controller.text.trim(),
          _option4Controller.text.trim(),
        ],
        'correctOptionIndex': _correctOptionIndex,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // Add to 'questions' collection, sub-collection based on category or just a field?
      // Assuming a generic structure based on standard quiz apps. 
      // If your app uses a specific structure, ensure this matches. 
      // For now, I'll allow selecting a category collection.
      
      await FirebaseFirestore.instance
          .collection('categories')
          .doc(_selectedCategory)
          .collection('questions')
          .add(questionData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Question added successfully!')));
        _questionController.clear();
        _option1Controller.clear();
        _option2Controller.clear();
        _option3Controller.clear();
        _option4Controller.clear();
      }
    } catch (e) {
      if (mounted) {
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error adding question: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Panel"),
        backgroundColor: const Color(0xFF6a11cb),
      ),
      body: Container(
         height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6a11cb), Color(0xFF2575fc)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
             elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Add New Question",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF6a11cb)),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                      items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (val) => setState(() => _selectedCategory = val!),
                    ),
                     const SizedBox(height: 12),
                    TextFormField(
                      controller: _questionController,
                      decoration: const InputDecoration(labelText: 'Question Text', border: OutlineInputBorder()),
                      maxLines: 2,
                      validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    _buildOptionField(_option1Controller, "Option 1"),
                    _buildOptionField(_option2Controller, "Option 2"),
                    _buildOptionField(_option3Controller, "Option 3"),
                    _buildOptionField(_option4Controller, "Option 4"),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<int>(
                      value: _correctOptionIndex,
                      decoration: const InputDecoration(labelText: 'Correct Option', border: OutlineInputBorder()),
                      items: List.generate(4, (index) => DropdownMenuItem(value: index, child: Text("Option ${index + 1}"))),
                      onChanged: (val) => setState(() => _correctOptionIndex = val!),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _addQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6a11cb),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Save Question", style: TextStyle(fontSize: 18)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        validator: (val) => val == null || val.isEmpty ? 'Required' : null,
      ),
    );
  }
}
