/// Central API endpoint constants used across remote data sources.
class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'http://localhost:5678/';

  /// Active n8n webhook triggered when a visitor submits the contact form.
  static const String n8nContactWebhookUrl =
      'webhook/2cafad5b-083f-4162-8bc8-3848abf10ac8';
}
