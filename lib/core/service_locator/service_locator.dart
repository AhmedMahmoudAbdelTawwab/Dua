import 'package:chat_app/core/service_locator/service_locator.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final serviceLocator = GetIt.instance;

@injectableInit
void configureDependencies() => serviceLocator.init();
