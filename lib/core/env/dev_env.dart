import 'package:envied/envied.dart';

part 'dev_env.g.dart';

@Envied(path: '.env.dev')
abstract class DevEnv {
  /// Configs
  @EnviedField(varName: 'NAME')
  static const String name = _DevEnv.name;
  @EnviedField(varName: 'ENV_NAME')
  static const String envName = _DevEnv.envName;
  @EnviedField(varName: 'APP_NAME')
  static const String appName = _DevEnv.appName;

  @EnviedField(varName: 'PACKAGE_NAME')
  static const String packageName = _DevEnv.packageName;
}
