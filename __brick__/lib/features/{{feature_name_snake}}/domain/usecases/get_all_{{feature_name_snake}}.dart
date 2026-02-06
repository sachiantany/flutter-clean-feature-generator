import 'package:dartz/dartz.dart';
import '../entities/{{feature_name_snake}}.dart';
import '../repositories/{{feature_name_snake}}_repository.dart';

class GetAll{{feature_name_pascal}}s {
  final {{feature_name_pascal}}Repository repository;

  GetAll{{feature_name_pascal}}s(this.repository);

  Future<Either<Exception, List<{{feature_name_pascal}}>>> call() async {
    return await repository.getAll{{feature_name_pascal}}s();
  }
}
