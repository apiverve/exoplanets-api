import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Validation rule for a parameter.
class ValidationRule {
  final String type;
  final bool required;
  final num? min;
  final num? max;
  final int? minLength;
  final int? maxLength;
  final String? format;
  final List<String>? enumValues;

  const ValidationRule({
    required this.type,
    required this.required,
    this.min,
    this.max,
    this.minLength,
    this.maxLength,
    this.format,
    this.enumValues,
  });
}

/// Exception thrown when parameter validation fails.
class ExoplanetsValidationException implements Exception {
  final List<String> errors;

  ExoplanetsValidationException(this.errors);

  @override
  String toString() => 'ExoplanetsValidationException: ${errors.join("; ")}';
}

/// Format validation patterns.
final _formatPatterns = {
  'email': RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$'),
  'url': RegExp(r'^https?://.+'),
  'ip': RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$'),
  'date': RegExp(r'^\d{4}-\d{2}-\d{2}$'),
  'hexColor': RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'),
};

/// Exoplanets API client.
///
/// For more information, visit: https://apiverve.com/marketplace/exoplanets?utm_source=dart&utm_medium=referral&utm_content=readme
///
/// Parameters:
/// * [name] - Planet name, e.g. Kepler-22 b, Proxima Cen b or Proxima Centauri b; spacing, case and hyphens are ignored, and spelled-out constellation and Greek letter names (51 Pegasi b, Epsilon Eridani b) are read as the archive's abbreviations. A host star name lists its planets [maxLength: 80]
/// * [host] - Host star name, e.g. TRAPPIST-1, to list every planet in that system innermost first [maxLength: 80]
/// * [method] - Discovery method filter: transit, radial velocity (rv), imaging, microlensing, astrometry, transit timing variations, eclipse timing variations, pulsar timing, pulsation timing variations, orbital brightness modulation or disk kinematics [maxLength: 40]
/// * [year] - Discovery year filter, e.g. 2016 [min: 1989, max: 2100]
/// * [type] - Planet type filter: terrestrial, super-earth, neptune-like, gas giant, or hot jupiter (a gas giant with an orbit under 10 days) [maxLength: 20]
/// * [habitable] - true lists only planets in the optimistic habitable zone (0.32 to 1.78 times Earth's sunlight); false only those outside it
/// * [limit] - Maximum planets to return, 1 to 100. Free plans get up to 10 [min: 1, max: 100]
class ExoplanetsClient {
  final String apiKey;
  final String baseUrl;
  final http.Client _httpClient;

  /// Validation rules for parameters.
  static final Map<String, ValidationRule> _validationRules = <String, ValidationRule>{
    'name': ValidationRule(type: 'string', required: false, maxLength: 80),
    'host': ValidationRule(type: 'string', required: false, maxLength: 80),
    'method': ValidationRule(type: 'string', required: false, maxLength: 40),
    'year': ValidationRule(type: 'integer', required: false, min: 1989, max: 2100),
    'type': ValidationRule(type: 'string', required: false, maxLength: 20),
    'habitable': ValidationRule(type: 'boolean', required: false),
    'limit': ValidationRule(type: 'integer', required: false, min: 1, max: 100),
  };

  ExoplanetsClient(this.apiKey, {
    this.baseUrl = 'https://api.apiverve.com/v1/exoplanets',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  /// Validates parameters against defined rules.
  /// Throws [ExoplanetsValidationException] if validation fails.
  void _validateParams(Map<String, dynamic> params) {
    final errors = <String>[];

    for (final entry in _validationRules.entries) {
      final paramName = entry.key;
      final rule = entry.value;
      final value = params[paramName];

      // Check required
      if (rule.required && (value == null || (value is String && value.isEmpty))) {
        errors.add('Required parameter [$paramName] is missing');
        continue;
      }

      if (value == null) continue;

      // Type-specific validation
      if (rule.type == 'integer' || rule.type == 'number') {
        final numValue = value is num ? value : num.tryParse(value.toString());
        if (numValue == null) {
          errors.add('Parameter [$paramName] must be a valid ${rule.type}');
          continue;
        }
        if (rule.min != null && numValue < rule.min!) {
          errors.add('Parameter [$paramName] must be at least ${rule.min}');
        }
        if (rule.max != null && numValue > rule.max!) {
          errors.add('Parameter [$paramName] must be at most ${rule.max}');
        }
      } else if (rule.type == 'string' && value is String) {
        if (rule.minLength != null && value.length < rule.minLength!) {
          errors.add('Parameter [$paramName] must be at least ${rule.minLength} characters');
        }
        if (rule.maxLength != null && value.length > rule.maxLength!) {
          errors.add('Parameter [$paramName] must be at most ${rule.maxLength} characters');
        }
        if (rule.format != null && _formatPatterns.containsKey(rule.format)) {
          if (!_formatPatterns[rule.format]!.hasMatch(value)) {
            errors.add('Parameter [$paramName] must be a valid ${rule.format}');
          }
        }
      }

      // Enum validation
      if (rule.enumValues != null && rule.enumValues!.isNotEmpty) {
        if (!rule.enumValues!.contains(value.toString())) {
          errors.add('Parameter [$paramName] must be one of: ${rule.enumValues!.join(", ")}');
        }
      }
    }

    if (errors.isNotEmpty) {
      throw ExoplanetsValidationException(errors);
    }
  }

  /// Execute a request to the Exoplanets API.
  ///
  /// Parameters are validated before sending the request.
  Future<ExoplanetsResponse> execute(Map<String, dynamic> params) async {
    // Validate parameters
    _validateParams(params);
    if (apiKey.isEmpty) {
      throw ExoplanetsException('API key is required. Get your API key at: https://apiverve.com');
    }

    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: params.map((key, value) => MapEntry(key, value.toString())),
      );

      final response = await _httpClient.get(
        uri,
        headers: {
          'x-api-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return ExoplanetsResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw ExoplanetsException('Invalid API key');
      } else if (response.statusCode == 404) {
        throw ExoplanetsException('Resource not found');
      } else {
        throw ExoplanetsException('API error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ExoplanetsException) rethrow;
      throw ExoplanetsException('Request failed: $e');
    }
  }


  /// Close the HTTP client.
  void close() {
    _httpClient.close();
  }
}

/// Exception thrown by the Exoplanets API client.
class ExoplanetsException implements Exception {
  final String message;

  ExoplanetsException(this.message);

  @override
  String toString() => 'ExoplanetsException: $message';
}
