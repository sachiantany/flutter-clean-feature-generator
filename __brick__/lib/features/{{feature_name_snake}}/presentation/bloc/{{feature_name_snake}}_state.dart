import 'package:equatable/equatable.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';

enum {{feature_name_pascal}}Status {
  initial,
  loading,
  success,
  error,
}

class {{feature_name_pascal}}State extends Equatable {
  final {{feature_name_pascal}}Status status;
  final List<{{feature_name_pascal}}> {{feature_name_camel}}s;
  final {{feature_name_pascal}}? selected{{feature_name_pascal}};
  final String? errorMessage;

  const {{feature_name_pascal}}State({
    this.status = {{feature_name_pascal}}Status.initial,
    this.{{feature_name_camel}}s = const [],
    this.selected{{feature_name_pascal}},
    this.errorMessage,
  });

  {{feature_name_pascal}}State copyWith({
    {{feature_name_pascal}}Status? status,
    List<{{feature_name_pascal}}>? {{feature_name_camel}}s,
    {{feature_name_pascal}}? selected{{feature_name_pascal}},
    String? errorMessage,
  }) {
    return {{feature_name_pascal}}State(
      status: status ?? this.status,
      {{feature_name_camel}}s: {{feature_name_camel}}s ?? this.{{feature_name_camel}}s,
      selected{{feature_name_pascal}}: selected{{feature_name_pascal}} ?? this.selected{{feature_name_pascal}},
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        {{feature_name_camel}}s,
        selected{{feature_name_pascal}},
        errorMessage,
      ];
}
