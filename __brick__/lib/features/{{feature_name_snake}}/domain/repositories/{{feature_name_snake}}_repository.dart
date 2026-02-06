import 'package:dartz/dartz.dart';
import '../entities/{{feature_name_snake}}.dart';

abstract class {{feature_name_pascal}}Repository {
  /// Get all {{feature_name.snakeCase()}}
  Future<Either<Exception, List<{{feature_name_pascal}}>>> getAll{{feature_name_pascal}}s();

  /// Get {{feature_name.snakeCase()}} by ID
  Future<Either<Exception, {{feature_name_pascal}}>> get{{feature_name_pascal}}ById(int id);

  /// Create new {{feature_name.snakeCase()}}
  Future<Either<Exception, {{feature_name_pascal}}>> create{{feature_name_pascal}}({{feature_name_pascal}} {{feature_name_camel}});

  /// Update existing {{feature_name.snakeCase()}}
  Future<Either<Exception, {{feature_name_pascal}}>> update{{feature_name_pascal}}({{feature_name_pascal}} {{feature_name_camel}});

  /// Delete {{feature_name.snakeCase()}}
  Future<Either<Exception, void>> delete{{feature_name_pascal}}(int id);
{{#include_sync}}

  /// Sync {{feature_name.snakeCase()}} with remote server
  Future<Either<Exception, List<{{feature_name_pascal}}>>> sync{{feature_name_pascal}}s();
{{/include_sync}}
}
