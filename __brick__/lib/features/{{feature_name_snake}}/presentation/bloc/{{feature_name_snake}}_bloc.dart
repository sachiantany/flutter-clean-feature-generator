import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_{{feature_name_snake}}.dart';
import '../../domain/usecases/delete_{{feature_name_snake}}.dart';
import '../../domain/usecases/get_{{feature_name_snake}}.dart';
import '../../domain/usecases/get_all_{{feature_name_snake}}.dart';
import '../../domain/usecases/update_{{feature_name_snake}}.dart';
import '{{feature_name_snake}}_event.dart';
import '{{feature_name_snake}}_state.dart';

class {{feature_name_pascal}}Bloc extends Bloc<{{feature_name_pascal}}Event, {{feature_name_pascal}}State> {
  final GetAll{{feature_name_pascal}}s getAll{{feature_name_pascal}}s;
  final Get{{feature_name_pascal}} get{{feature_name_pascal}};
  final Create{{feature_name_pascal}} create{{feature_name_pascal}};
  final Update{{feature_name_pascal}} update{{feature_name_pascal}};
  final Delete{{feature_name_pascal}} delete{{feature_name_pascal}};

  {{feature_name_pascal}}Bloc({
    required this.getAll{{feature_name_pascal}}s,
    required this.get{{feature_name_pascal}},
    required this.create{{feature_name_pascal}},
    required this.update{{feature_name_pascal}},
    required this.delete{{feature_name_pascal}},
  }) : super(const {{feature_name_pascal}}State()) {
    on<Load{{feature_name_pascal}}s>(_onLoad{{feature_name_pascal}}s);
    on<Load{{feature_name_pascal}}ById>(_onLoad{{feature_name_pascal}}ById);
    on<Create{{feature_name_pascal}}Event>(_onCreate{{feature_name_pascal}});
    on<Update{{feature_name_pascal}}Event>(_onUpdate{{feature_name_pascal}});
    on<Delete{{feature_name_pascal}}Event>(_onDelete{{feature_name_pascal}});
  }

  Future<void> _onLoad{{feature_name_pascal}}s(
    Load{{feature_name_pascal}}s event,
    Emitter<{{feature_name_pascal}}State> emit,
  ) async {
    emit(state.copyWith(status: {{feature_name_pascal}}Status.loading));

    final result = await getAll{{feature_name_pascal}}s();

    result.fold(
      (failure) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.error,
        errorMessage: failure.toString(),
      )),
      ({{feature_name_camel}}s) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.success,
        {{feature_name_camel}}s: {{feature_name_camel}}s,
      )),
    );
  }

  Future<void> _onLoad{{feature_name_pascal}}ById(
    Load{{feature_name_pascal}}ById event,
    Emitter<{{feature_name_pascal}}State> emit,
  ) async {
    emit(state.copyWith(status: {{feature_name_pascal}}Status.loading));

    final result = await get{{feature_name_pascal}}(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.error,
        errorMessage: failure.toString(),
      )),
      ({{feature_name_camel}}) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.success,
        selected{{feature_name_pascal}}: {{feature_name_camel}},
      )),
    );
  }

  Future<void> _onCreate{{feature_name_pascal}}(
    Create{{feature_name_pascal}}Event event,
    Emitter<{{feature_name_pascal}}State> emit,
  ) async {
    emit(state.copyWith(status: {{feature_name_pascal}}Status.loading));

    final result = await create{{feature_name_pascal}}(event.{{feature_name_camel}});

    result.fold(
      (failure) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.error,
        errorMessage: failure.toString(),
      )),
      ({{feature_name_camel}}) {
        final updated{{feature_name_pascal}}s = [...state.{{feature_name_camel}}s, {{feature_name_camel}}];
        emit(state.copyWith(
          status: {{feature_name_pascal}}Status.success,
          {{feature_name_camel}}s: updated{{feature_name_pascal}}s,
        ));
      },
    );
  }

  Future<void> _onUpdate{{feature_name_pascal}}(
    Update{{feature_name_pascal}}Event event,
    Emitter<{{feature_name_pascal}}State> emit,
  ) async {
    emit(state.copyWith(status: {{feature_name_pascal}}Status.loading));

    final result = await update{{feature_name_pascal}}(event.{{feature_name_camel}});

    result.fold(
      (failure) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.error,
        errorMessage: failure.toString(),
      )),
      (updated{{feature_name_pascal}}) {
        final updated{{feature_name_pascal}}s = state.{{feature_name_camel}}s
            .map((item) =>
                {{#has_id_field}}item.id == updated{{feature_name_pascal}}.id{{/has_id_field}}{{^has_id_field}}item == event.{{feature_name_camel}}{{/has_id_field}} ? updated{{feature_name_pascal}} : item)
            .toList();
        emit(state.copyWith(
          status: {{feature_name_pascal}}Status.success,
          {{feature_name_camel}}s: updated{{feature_name_pascal}}s,
        ));
      },
    );
  }

  Future<void> _onDelete{{feature_name_pascal}}(
    Delete{{feature_name_pascal}}Event event,
    Emitter<{{feature_name_pascal}}State> emit,
  ) async {
    emit(state.copyWith(status: {{feature_name_pascal}}Status.loading));

    final result = await delete{{feature_name_pascal}}(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: {{feature_name_pascal}}Status.error,
        errorMessage: failure.toString(),
      )),
      (_) {
        final updated{{feature_name_pascal}}s =
            state.{{feature_name_camel}}s.where((item) => {{#has_id_field}}item.id != event.id{{/has_id_field}}{{^has_id_field}}true{{/has_id_field}}).toList();
        emit(state.copyWith(
          status: {{feature_name_pascal}}Status.success,
          {{feature_name_camel}}s: updated{{feature_name_pascal}}s,
        ));
      },
    );
  }
}
