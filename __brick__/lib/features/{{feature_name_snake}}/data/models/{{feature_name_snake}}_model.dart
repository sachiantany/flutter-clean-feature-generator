import 'package:drift/drift.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';

class {{feature_name_pascal}}Model extends {{feature_name_pascal}} {
  const {{feature_name_pascal}}Model({
    {{#parsed_fields}}
    required {{type}} {{name_camel}},
    {{/parsed_fields}}
  }) : super(
    {{#parsed_fields}}
    {{name_camel}}: {{name_camel}},
    {{/parsed_fields}}
  );

  /// Convert from Entity to Model
  factory {{feature_name_pascal}}Model.fromEntity({{feature_name_pascal}} entity) {
    return {{feature_name_pascal}}Model(
      {{#parsed_fields}}
      {{name_camel}}: entity.{{name_camel}},
      {{/parsed_fields}}
    );
  }

  /// Convert from JSON
  factory {{feature_name_pascal}}Model.fromJson(Map<String, dynamic> json) {
    return {{feature_name_pascal}}Model(
      {{#parsed_fields}}
      {{name_camel}}: json['{{name_snake}}']{{#is_int}} as int{{/is_int}}{{#is_double}} as double{{/is_double}}{{#is_bool}} as bool{{/is_bool}}{{#is_string}} as String{{/is_string}}{{#is_datetime}} != null ? DateTime.parse(json['{{name_snake}}'] as String) : DateTime.now(){{/is_datetime}},
      {{/parsed_fields}}
    });
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      {{#parsed_fields}}
      '{{name_snake}}': {{#is_datetime}}{{name_camel}}.toIso8601String(){{/is_datetime}}{{^is_datetime}}{{name_camel}}{{/is_datetime}},
      {{/parsed_fields}}
    };
  }
{{#use_drift}}

  /// Convert from Drift Companion
  factory {{feature_name_pascal}}Model.fromCompanion({{feature_name_pascal}}TableCompanion companion) {
    return {{feature_name_pascal}}Model(
      {{#parsed_fields}}
      {{name_camel}}: companion.{{name_camel}}.value,
      {{/parsed_fields}}
    );
  }

  /// Convert to Drift Companion
  {{feature_name_pascal}}TableCompanion toCompanion() {
    return {{feature_name_pascal}}TableCompanion(
      {{#parsed_fields}}
      {{name_camel}}: Value({{name_camel}}),
      {{/parsed_fields}}
    );
  }
{{/use_drift}}

  @override
  {{feature_name_pascal}}Model copyWith({
    {{#parsed_fields}}
    {{type}}? {{name_camel}},
    {{/parsed_fields}}
  }) {
    return {{feature_name_pascal}}Model(
      {{#parsed_fields}}
      {{name_camel}}: {{name_camel}} ?? this.{{name_camel}},
      {{/parsed_fields}}
    );
  }
}
