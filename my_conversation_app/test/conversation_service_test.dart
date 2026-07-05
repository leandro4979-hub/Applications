import 'package:flutter_test/flutter_test.dart';
import 'package:my_conversation_app/services/conversation_service.dart';

void main() {
  late ConversationService service;

  setUp(() {
    service = ConversationService();
  });

  test('stores the user name and uses it later', () {
    final firstReply = service.handleInput('my name is Maya');
    final secondReply = service.handleInput('what is my name');

    expect(firstReply, contains('Maya'));
    expect(secondReply, contains('Maya'));
  });

  test('responds to greetings and goodbyes', () {
    expect(service.handleInput('hello'), contains('Hello'));
    expect(service.handleInput('bye'), contains('Goodbye'));
  });
}
