import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../models/{{feature_name_snake}}_model.dart';

abstract class {{feature_name_pascal}}LocalDataSource {
  Future<List<{{feature_name_pascal}}Model>> getAll{{feature_name_pascal}}s();
  Future<{{feature_name_pascal}}Model> get{{feature_name_pascal}}ById(int id);
  Future<{{feature_name_pascal}}Model> create{{feature_name_pascal}}({{feature_name_pascal}}Model {{feature_name_camel}});
  Future<{{feature_name_pascal}}Model> update{{feature_name_pascal}}({{feature_name_pascal}}Model {{feature_name_camel}});
  Future<void> delete{{feature_name_pascal}}(int id);
}
{{#use_drift}}

class {{feature_name_pascal}}LocalDataSourceImpl implements {{feature_name_pascal}}LocalDataSource {
  final AppDatabase database;

  {{feature_name_pascal}}LocalDataSourceImpl(this.database);

  @override
  Future<List<{{feature_name_pascal}}Model>> getAll{{feature_name_pascal}}s() async {
    try {
      final results = await database.select(database.{{feature_name_camel}}Table).get();
      return results.map((row) => _rowToModel(row)).toList();
    } catch (e) {
      throw Exception('Failed to fetch {{feature_name.snakeCase()}}s: $e');
    }
  }

  @override
  Future<{{feature_name_pascal}}Model> get{{feature_name_pascal}}ById(int id) async {
    try {
      final result = await (database.select(database.{{feature_name_camel}}Table)
            ..where((tbl) => tbl.id.equals(id)))
          .getSingle();
      return _rowToModel(result);
    } catch (e) {
      throw Exception('Failed to fetch {{feature_name.snakeCase()}} with id $id: $e');
    }
  }

  @override
  Future<{{feature_name_pascal}}Model> create{{feature_name_pascal}}({{feature_name_pascal}}Model {{feature_name_camel}}) async {
    try {
      final id = await database.into(database.{{feature_name_camel}}Table).insert(
        {{feature_name_pascal}}TableCompanion(
          {{#parsed_fields}}
          {{^name.equals.id}}{{name_camel}}: Value({{feature_name_camel}}.{{name_camel}}),
          {{/name.equals.id}}{{/parsed_fields}}
        ),
      );
      return {{feature_name_camel}}.copyWith(id: id);
    } catch (e) {
      throw Exception('Failed to create {{feature_name.snakeCase()}}: $e');
    }
  }

  @override
  Future<{{feature_name_pascal}}Model> update{{feature_name_pascal}}({{feature_name_pascal}}Model {{feature_name_camel}}) async {
    try {
      await database.update(database.{{feature_name_camel}}Table).replace(
        {{feature_name_pascal}}TableCompanion(
          {{#parsed_fields}}
          {{name_camel}}: Value({{feature_name_camel}}.{{name_camel}}),
          {{/parsed_fields}}
        ),
      );
      return {{feature_name_camel}};
    } catch (e) {
      throw Exception('Failed to update {{feature_name.snakeCase()}}: $e');
    }
  }

  @override
  Future<void> delete{{feature_name_pascal}}(int id) async {
    try {
      await (database.delete(database.{{feature_name_camel}}Table)
            ..where((tbl) => tbl.id.equals(id)))
          .go();
    } catch (e) {
      throw Exception('Failed to delete {{feature_name.snakeCase()}}: $e');
    }
  }

  {{feature_name_pascal}}Model _rowToModel({{feature_name_pascal}}TableData row) {
    return {{feature_name_pascal}}Model(
      {{#parsed_fields}}
      {{name_camel}}: row.{{name_camel}},
      {{/parsed_fields}}
    );
  }
}
{{/use_drift}}
