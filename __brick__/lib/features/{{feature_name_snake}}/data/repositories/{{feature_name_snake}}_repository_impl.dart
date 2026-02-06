import 'package:dartz/dartz.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';
import '../../domain/repositories/{{feature_name_snake}}_repository.dart';
import '../datasources/{{feature_name_snake}}_local_data_source.dart';
import '../models/{{feature_name_snake}}_model.dart';

class {{feature_name_pascal}}RepositoryImpl implements {{feature_name_pascal}}Repository {
  final {{feature_name_pascal}}LocalDataSource localDataSource;

  {{feature_name_pascal}}RepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<Either<Exception, List<{{feature_name_pascal}}>>> getAll{{feature_name_pascal}}s() async {
    try {
      final result = await localDataSource.getAll{{feature_name_pascal}}s();
      return Right(result);
    } catch (e) {
      return Left(Exception('Failed to get all {{feature_name.snakeCase()}}s: $e'));
    }
  }

  @override
  Future<Either<Exception, {{feature_name_pascal}}>> get{{feature_name_pascal}}ById(int id) async {
    try {
      final result = await localDataSource.get{{feature_name_pascal}}ById(id);
      return Right(result);
    } catch (e) {
      return Left(Exception('Failed to get {{feature_name.snakeCase()}} by id: $e'));
    }
  }

  @override
  Future<Either<Exception, {{feature_name_pascal}}>> create{{feature_name_pascal}}({{feature_name_pascal}} {{feature_name_camel}}) async {
    try {
      final model = {{feature_name_pascal}}Model.fromEntity({{feature_name_camel}});
      final result = await localDataSource.create{{feature_name_pascal}}(model);
      return Right(result);
    } catch (e) {
      return Left(Exception('Failed to create {{feature_name.snakeCase()}}: $e'));
    }
  }

  @override
  Future<Either<Exception, {{feature_name_pascal}}>> update{{feature_name_pascal}}({{feature_name_pascal}} {{feature_name_camel}}) async {
    try {
      final model = {{feature_name_pascal}}Model.fromEntity({{feature_name_camel}});
      final result = await localDataSource.update{{feature_name_pascal}}(model);
      return Right(result);
    } catch (e) {
      return Left(Exception('Failed to update {{feature_name.snakeCase()}}: $e'));
    }
  }

  @override
  Future<Either<Exception, void>> delete{{feature_name_pascal}}(int id) async {
    try {
      await localDataSource.delete{{feature_name_pascal}}(id);
      return const Right(null);
    } catch (e) {
      return Left(Exception('Failed to delete {{feature_name.snakeCase()}}: $e'));
    }
  }
{{#include_sync}}

  @override
  Future<Either<Exception, List<{{feature_name_pascal}}>>> sync{{feature_name_pascal}}s() async {
    try {
      // TODO: Implement sync logic with remote API
      final result = await localDataSource.getAll{{feature_name_pascal}}s();
      return Right(result);
    } catch (e) {
      return Left(Exception('Failed to sync {{feature_name.snakeCase()}}s: $e'));
    }
  }
{{/include_sync}}
}
