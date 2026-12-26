import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../sample/sample_data.dart';
import '../sample/sample_repositories.dart';
import 'di_inject.config.dart';

/// file will be generated

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: true, // default
)
void configureDependencies() =>
    useSampleData ? registerSampleDependencies(getIt) : getIt.init();
