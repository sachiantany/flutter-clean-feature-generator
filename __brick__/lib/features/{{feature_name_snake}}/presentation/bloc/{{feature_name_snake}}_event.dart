import 'package:equatable/equatable.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';

abstract class {{feature_name_pascal}}Event extends Equatable {
  const {{feature_name_pascal}}Event();

  @override
  List<Object?> get props => [];
}

class Load{{feature_name_pascal}}s extends {{feature_name_pascal}}Event {
  const Load{{feature_name_pascal}}s();
}

class Load{{feature_name_pascal}}ById extends {{feature_name_pascal}}Event {
  final int id;

  const Load{{feature_name_pascal}}ById(this.id);

  @override
  List<Object?> get props => [id];
}

class Create{{feature_name_pascal}}Event extends {{feature_name_pascal}}Event {
  final {{feature_name_pascal}} {{feature_name_camel}};

  const Create{{feature_name_pascal}}Event(this.{{feature_name_camel}});

  @override
  List<Object?> get props => [{{feature_name_camel}}];
}

class Update{{feature_name_pascal}}Event extends {{feature_name_pascal}}Event {
  final {{feature_name_pascal}} {{feature_name_camel}};

  const Update{{feature_name_pascal}}Event(this.{{feature_name_camel}});

  @override
  List<Object?> get props => [{{feature_name_camel}}];
}

class Delete{{feature_name_pascal}}Event extends {{feature_name_pascal}}Event {
  final int id;

  const Delete{{feature_name_pascal}}Event(this.id);

  @override
  List<Object?> get props => [id];
}
{{#include_sync}}

class Sync{{feature_name_pascal}}s extends {{feature_name_pascal}}Event {
  const Sync{{feature_name_pascal}}s();
}
{{/include_sync}}
