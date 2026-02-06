import 'package:dartz/dartz.dart';
import '../repositories/{{feature_name_snake}}_repository.dart';

class Delete{{feature_name_pascal}} {
  final {{feature_name_pascal}}Repository repository;

  Delete{{feature_name_pascal}}(this.repository);

  Future<Either<Exception, void>> call(int id) async {
    return await repository.delete{{feature_name_pascal}}(id);
  }
}
