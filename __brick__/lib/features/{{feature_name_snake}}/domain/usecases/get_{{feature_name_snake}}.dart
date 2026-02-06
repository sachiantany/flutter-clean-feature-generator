import 'package:dartz/dartz.dart';
import '../entities/{{feature_name_snake}}.dart';
import '../repositories/{{feature_name_snake}}_repository.dart';

class Get{{feature_name_pascal}} {
  final {{feature_name_pascal}}Repository repository;

  Get{{feature_name_pascal}}(this.repository);

  Future<Either<Exception, {{feature_name_pascal}}>> call(int id) async {
    return await repository.get{{feature_name_pascal}}ById(id);
  }
}
