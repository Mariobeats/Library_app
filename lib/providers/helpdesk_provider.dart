import 'package:flutter/material.dart';

class HelpDeskProvider extends ChangeNotifier {
  // Review rating state
  double _rating = 5.0;
  double get rating => _rating;

  void setRating(double newRating) {
    _rating = newRating;
    notifyListeners();
  }

  // Simulated AI assistant message list
  // Format: {'sender': 'user' | 'assistant', 'message': String, 'time': DateTime}
  final List<Map<String, dynamic>> _chatMessages = [
    {
      'sender': 'assistant',
      'message': 'Hello! Welcome to the Radhe Radhe Self Study Centre Assistant. How can I help you today?',
      'time': DateTime.now(),
    }
  ];

  List<Map<String, dynamic>> get chatMessages => List.unmodifiable(_chatMessages);

  bool _isTyping = false;
  bool get isTyping => _isTyping;

  // TODO: Replace with actual Gemini/Firebase AI Assistant API call in future
  Future<void> sendChatMessage(String text) async {
    if (text.trim().isEmpty) return;

    _chatMessages.add({
      'sender': 'user',
      'message': text,
      'time': DateTime.now(),
    });
    notifyListeners();

    _isTyping = true;
    notifyListeners();

    // Simulate network delay for AI response
    await Future.delayed(const Duration(seconds: 1));

    String botResponse = 'Thank you for your question. As of now, I am operating in offline demo mode. You can check the available shifts in the Registration section!';
    
    final normalizedText = text.toLowerCase();
    if (normalizedText.contains('shift') || normalizedText.contains('time') || normalizedText.contains('hour')) {
      botResponse = 'Radhe Radhe Self Study Centre offers 3 shifts: \n• Full Time (7:00 AM - 10:20 PM)\n• Morning (7:00 AM - 3:00 PM)\n• Evening (3:00 PM - 10:20 PM)';
    } else if (normalizedText.contains('location') || normalizedText.contains('where') || normalizedText.contains('address')) {
      botResponse = 'We are located at: 103/c Nagin Nagar, Indore, Madhya Pradesh.';
    } else if (normalizedText.contains('fee') || normalizedText.contains('charge') || normalizedText.contains('price')) {
      botResponse = 'Our fee is very nominal. Please contact the help desk at 8718850098 or 810978488 for the latest pricing plans.';
    } else if (normalizedText.contains('wifi') || normalizedText.contains('facility') || normalizedText.contains('internet')) {
      botResponse = 'We offer high-speed Wi-Fi, air-conditioned halls, comfortable chairs, and a quiet study environment.';
    }

    _chatMessages.add({
      'sender': 'assistant',
      'message': botResponse,
      'time': DateTime.now(),
    });
    
    _isTyping = false;
    notifyListeners();
  }

  void clearChat() {
    _chatMessages.clear();
    _chatMessages.add({
      'sender': 'assistant',
      'message': 'Hello! Welcome to the Radhe Radhe Self Study Centre Assistant. How can I help you today?',
      'time': DateTime.now(),
    });
    notifyListeners();
  }
}
