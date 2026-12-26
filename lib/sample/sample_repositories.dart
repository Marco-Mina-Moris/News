import 'package:get_it/get_it.dart';

import '../model/NewsResponse.dart';
import '../model/SourceResponse.dart';
import '../repository/news/repository/news_repository.dart';
import '../repository/source/repository/source_repository.dart';
import '../ui/home/category/cubit/source_view_model.dart';
import '../ui/home/news/cubit/news_view_model.dart';
import 'sample_data.dart';

class SampleSourceRepository implements SourceRepository {
  @override
  Future<SourceResponse?> getSources(String categoryId) async =>
      SampleData.sources(categoryId);
}

class SampleNewsRepository implements NewsRepository {
  @override
  Future<NewsResponse?> getNewsBySourceId(String sourceId) async =>
      SampleData.articles(sourceId);
}

/// Stands in for the generated `init()`, which would also create the API client.
void registerSampleDependencies(GetIt getIt) {
  getIt.registerFactory<SourceRepository>(() => SampleSourceRepository());
  getIt.registerFactory<NewsRepository>(() => SampleNewsRepository());
  getIt.registerFactory<SourceViewModel>(
      () => SourceViewModel(sourceRepository: getIt<SourceRepository>()));
  getIt.registerFactory<NewsViewModel>(
      () => NewsViewModel(newsRepository: getIt<NewsRepository>()));
}
