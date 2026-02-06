import 'package:mason/mason.dart';
import 'package:recase/recase.dart';

void run(HookContext context) {
  final logger = context.logger;

  // Get variables
  final featureName = context.vars['feature_name'] as String;
  final fieldsInput = context.vars['fields'] as String;
  final useDrift = context.vars['use_drift'] as bool;
  final includeSync = context.vars['include_sync'] as bool;

  logger.info('Generating feature: $featureName');
  logger.info('Fields: $fieldsInput');

  // Parse fields
  final parsedFields = _parseFields(fieldsInput);

  // Add computed variables
  final featureNameReCase = ReCase(featureName);
  context.vars = {
    ...context.vars,
    'feature_name_pascal': featureNameReCase.pascalCase,
    'feature_name_camel': featureNameReCase.camelCase,
    'feature_name_snake': featureNameReCase.snakeCase,
    'feature_name_title': featureNameReCase.titleCase,
    'parsed_fields': parsedFields,
    'has_id_field': parsedFields.any((f) => f['name'] == 'id'),
    'non_id_fields': parsedFields.where((f) => f['name'] != 'id').toList(),
    'use_drift': useDrift,
    'include_sync': includeSync,
  };

  logger.success('Parsed ${parsedFields.length} fields');
}

List<Map<String, dynamic>> _parseFields(String input) {
  final fields = <Map<String, dynamic>>[];
  final parts = input.trim().split(RegExp(r'\s+'));

  for (final part in parts) {
    if (part.isEmpty) continue;

    final fieldParts = part.split(':');
    final fieldName = fieldParts[0];
    final fieldType = fieldParts.length > 1 ? fieldParts[1] : 'String';

    // Convert type to proper Dart type
    final dartType = _getDartType(fieldType);
    final driftType = _getDriftType(fieldType);
    final isNullable = fieldType.endsWith('?');

    final fieldNameReCase = ReCase(fieldName);
    fields.add({
      'name': fieldName,
      'name_pascal': fieldNameReCase.pascalCase,
      'name_camel': fieldNameReCase.camelCase,
      'name_snake': fieldNameReCase.snakeCase,
      'name_title': fieldNameReCase.titleCase,
      'type': dartType,
      'type_raw': fieldType,
      'drift_type': driftType,
      'is_nullable': isNullable,
      'is_string': dartType.startsWith('String'),
      'is_int': dartType.startsWith('int'),
      'is_double': dartType.startsWith('double'),
      'is_bool': dartType.startsWith('bool'),
      'is_datetime': dartType.startsWith('DateTime'),
      'default_value': _getDefaultValue(dartType),
    });
  }

  return fields;
}

String _getDartType(String type) {
  final cleanType = type.replaceAll('?', '');
  final isNullable = type.endsWith('?');

  final typeMap = {
    'int': 'int',
    'integer': 'int',
    'double': 'double',
    'float': 'double',
    'bool': 'bool',
    'boolean': 'bool',
    'string': 'String',
    'str': 'String',
    'datetime': 'DateTime',
    'date': 'DateTime',
  };

  final dartType = typeMap[cleanType.toLowerCase()] ?? 'String';
  return isNullable ? '$dartType?' : dartType;
}

String _getDriftType(String type) {
  final cleanType = type.replaceAll('?', '').toLowerCase();

  final typeMap = {
    'int': 'integer',
    'integer': 'integer',
    'double': 'real',
    'float': 'real',
    'bool': 'boolean',
    'boolean': 'boolean',
    'string': 'text',
    'str': 'text',
    'datetime': 'dateTime',
    'date': 'dateTime',
  };

  return typeMap[cleanType] ?? 'text';
}

String _getDefaultValue(String dartType) {
  final cleanType = dartType.replaceAll('?', '');

  final defaultMap = {
    'int': '0',
    'double': '0.0',
    'bool': 'false',
    'String': "''",
    'DateTime': 'DateTime.now()',
  };

  return defaultMap[cleanType] ?? "''";
}
