import 'package:dio/dio.dart';
import '../core/constants/api_endpoints.dart';
import '../data/models/latlng_model.dart';

class ChatMessage {
  final String role;
  final String content;

  ChatMessage({required this.role, required this.content});

  Map<String, dynamic> toJson() => {'role': role, 'content': content};
}

class ModerationResult {
  final bool approved;
  final String? reason;

  ModerationResult({required this.approved, this.reason});
}

class AIService {
  final Dio _dio;
  final String? _apiKey;
  static const String _model = 'gpt-4.1-2025-04-14';

  AIService({String? apiKey})
      : _dio = Dio(),
        _apiKey = apiKey;

  Future<String> sendMessage(
    List<ChatMessage> messages, {
    String? context,
  }) async {
    if (_apiKey == null) {
      return 'AI service not configured. Please provide an API key.';
    }

    try {
      final response = await _dio.post(
        '${ApiEndpoints.openRouterBaseUrl}${ApiEndpoints.chatCompletions}',
        options: Options(
          headers: {
            'Authorization': 'Bearer $_apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': _model,
          'messages': [
            {
              'role': 'system',
              'content': context ??
                  'You are an AI assistant for Oros laundry platform in Kenya.',
            },
            ...messages.map((m) => m.toJson()),
          ],
          'temperature': 0.7,
          'max_tokens': 1000,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final choices = data['choices'] as List;
      if (choices.isNotEmpty) {
        final message = choices[0]['message'] as Map<String, dynamic>;
        return message['content'] as String;
      }
      return 'No response generated.';
    } catch (e) {
      return 'Sorry, I could not process your request.';
    }
  }

  Future<String> findNearestRiders(
    LatLng providerLocation,
    Map<String, dynamic> orderDetails,
  ) async {
    final context = '''
      You are helping to find the nearest available riders for a laundry pickup.
      Provider location: ${providerLocation.lat}, ${providerLocation.lng}
      Order details: $orderDetails
      Respond with a brief recommendation for rider assignment.
    ''';

    return sendMessage(
      [
        ChatMessage(
          role: 'user',
          content:
              'New laundry pickup available: ${orderDetails['service']}. Find best rider match.',
        ),
      ],
      context: context,
    );
  }

  Future<ModerationResult> moderateChat(
    String message,
    List<String> participants,
  ) async {
    final context = '''
      You are a chat moderator for Oros laundry platform.
      Check if the following message is appropriate for business communication.
      Respond with "APPROVED" if ok, or "REJECTED: [reason]" if not appropriate.
    ''';

    final response = await sendMessage(
      [
        ChatMessage(
          role: 'user',
          content:
              'Moderate: "$message" - Participants: ${participants.join(', ')}',
        ),
      ],
      context: context,
    );

    final approved = response.toLowerCase().contains('approved');
    final reason = response.contains('REJECTED:')
        ? response.split('REJECTED:')[1].trim()
        : null;

    return ModerationResult(approved: approved, reason: reason);
  }

  Future<String> getCustomerSupport(String query) async {
    final context = '''
      You are a helpful customer support assistant for Oros laundry service in Kenya.
      Help customers with questions about:
      - Laundry services (wet wash, dry cleaning, ironing, carpet cleaning, etc.)
      - Order tracking and status
      - Pricing (in Kenya Shillings - KES)
      - Pickup and delivery
      - Complaints and claims
      Be friendly, professional, and concise.
    ''';

    return sendMessage(
      [ChatMessage(role: 'user', content: query)],
      context: context,
    );
  }
}

