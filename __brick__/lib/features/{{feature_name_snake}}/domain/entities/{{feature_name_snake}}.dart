import 'package:equatable/equatable.dart';

class {{feature_name_pascal}} extends Equatable {
  {{#parsed_fields}}
  final {{type}} {{name_camel}};
  {{/parsed_fields}}

  const {{feature_name_pascal}}({
    {{#parsed_fields}}
    required this.{{name_camel}},
    {{/parsed_fields}}
  });

  {{feature_name_pascal}} copyWith({
    {{#parsed_fields}}
    {{type}}? {{name_camel}},
    {{/parsed_fields}}
  }) {
    return {{feature_name_pascal}}(
      {{#parsed_fields}}
      {{name_camel}}: {{name_camel}} ?? this.{{name_camel}},
      {{/parsed_fields}}
    );
  }

  @override
  List<Object?> get props => [
    {{#parsed_fields}}
    {{name_camel}},
    {{/parsed_fields}}
  ];

  @override
  String toString() {
    return '{{feature_name_pascal}}({{#parsed_fields}}{{name_camel}}: ${{name_camel}}{{^-last}}, {{/-last}}{{/parsed_fields}})';
  }
}
