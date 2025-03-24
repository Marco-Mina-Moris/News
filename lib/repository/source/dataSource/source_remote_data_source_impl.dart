import 'package:injectable/injectable.dart';
import '../../../api/api_manger.dart';
import '../../../model/SourceResponse.dart';
import 'source_remote_data_source.dart';


@Injectable(as: SourceRemoteDataSource)
class SourceRemoteDataSourceImpl implements SourceRemoteDataSource {
  ApiManger apiManger;

  SourceRemoteDataSourceImpl({required this.apiManger});

  @override
  Future<SourceResponse?> getSources(String categoryId) async {
    var response = await apiManger.getSources(categoryId);
    return response;
  }
}
