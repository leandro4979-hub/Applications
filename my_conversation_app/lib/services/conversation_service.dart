class ConversationService {
  String? _userName;

  String handleInput(String rawInput) {
    final input = rawInput.trim();
    final normalizedInput = input.toLowerCase();

    if (input.isEmpty) {
      return 'Please say something so I can help.';
    }

    if (normalizedInput.contains('my name is')) {
      final prefix = 'my name is';
      final name = input.substring(input.toLowerCase().indexOf(prefix) + prefix.length).trim();
      if (name.isEmpty) {
        return 'I did not catch a name. Please say it again.';
      }
      _userName = name;
      return 'Nice to meet you, $name.';
    }

    if (normalizedInput.contains('what is my name') || normalizedInput.contains('who am i')) {
      if (_userName != null) {
        return 'Your name is $_userName.';
      }
      return 'I do not know your name yet. Tell me your name.';
    }

    if (normalizedInput.contains('hello') || normalizedInput.contains('hi')) {
      return 'Hello! I am your macOS conversation helper.';
    }

    if (normalizedInput.contains('bye') || normalizedInput.contains('goodbye')) {
      return 'Goodbye! I will be here when you need me.';
    }

    return 'I heard: "$input". I can help with greetings, names, and simple conversation.';
  }
}
