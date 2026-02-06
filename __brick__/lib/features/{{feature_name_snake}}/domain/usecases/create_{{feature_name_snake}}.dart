import 'package:dartz/dartz.dart';
import '../entities/{{feature_name_snake}}.dart';
import '../repositories/{{feature_name_snake}}_repository.dart';

class Create{{feature_name_pascal}} {
  final {{feature_name_pascal}}Repository repository;

  Create{{feature_name_pascal}}(this.repository);

  Future<Either<Exception, {{feature_name_pascal}}>> call({{feature_name_pascal}} {{feature_name_camel}}) async {
    return await repository.create{{feature_name_pascal}}({{feature_name_camel}});
  }
}
