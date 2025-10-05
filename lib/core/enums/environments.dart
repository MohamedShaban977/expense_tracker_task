import 'package:expense_tracker_lite/core/env/dev_env.dart';

enum Environments {
  development(
    envName: DevEnv.envName,
    packageName: DevEnv.packageName,
    name: DevEnv.name,
    appName: DevEnv.appName,
    asciiTitle: """
 _______   ___________    ____  _______  __        ______   .______   .___  ___.  _______ .__   __. .___________.
|       \\ |   ____\\   \\  /   / |   ____||  |      /  __  \\  |   _  \\  |   \\/   | |   ____||  \\ |  | |           |
|  .--.  ||  |__   \\   \\/   /  |  |__   |  |     |  |  |  | |  |_)  | |  \\  /  | |  |__   |   \\|  | `---|  |----`
|  |  |  ||   __|   \\      /   |   __|  |  |     |  |  |  | |   ___/  |  |\\/|  | |   __|  |  . `  |     |  |     
|  '--'  ||  |____   \\    /    |  |____ |  `----.|  `--'  | |  |      |  |  |  | |  |____ |  |\\   |     |  |     
|_______/ |_______|   \\__/     |_______||_______| \\______/  | _|      |__|  |__| |_______||__| \\__|     |__|
    """,
  );

  const Environments({
    required this.envName,
    required this.packageName,
    required this.name,
    required this.appName,
    required this.asciiTitle,
  });

  /// This is used as remote config key to get the current domain name.
  ///
  /// Example: `Environments.production.envName` will return `domain`.
  final String envName;
  final String packageName;
  final String appName;

  /// This is used as the string name of the environment.
  ///
  /// Example: `Environments.production.name` will return `production`.
  final String name;

  final String asciiTitle;

  // String get applePaySignaturePassphrase {
  //   switch (this) {
  //     case Environments.production:
  //     case Environments.staging:
  //       return ProductionEnv.applePaySignaturePassphrase;
  //     default:
  //       return TestingEnv.applePaySignaturePassphrase;
  //   }
  // }

  bool get isDevelopment => this == Environments.development;

  static Environments current = Environments.development;
}
