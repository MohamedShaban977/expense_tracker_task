import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/presentation/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppView extends HookWidget with AuthenticationHandlerMixin {
  const AppView({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    final showSemanticsDebugger = useState(false);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      useInheritedMediaQuery: true,
      builder: (context, child) => MultiBlocListener(
        listeners: [
          /// Handle AuthenticationState Changes
          BlocListener<AuthenticationBloc, AuthenticationState>(
            listener: (context, authState) => onAuthenticationChanges(
              context: context,
              authState: authState,
              router: AppRouter.router,
            ),
          ),
        ],
        child: MaterialApp.router(
          showSemanticsDebugger: showSemanticsDebugger.value,

          title: Environments.current.appName,

          locale: _locale(context.watch<LocaleBloc>().state),
          localizationsDelegates: localizationDelegates,
          supportedLocales: supportedLocale,
          debugShowCheckedModeBanner: false,

          routerConfig: AppRouter.router,
        ),
      ),
    );
  }

  Locale _locale(LocaleState state) {
    if (state.status == BlocStatus.success) {
      return SupportedLocales.fromLanguageCode(state.locale).toLocale;
    }

    return SupportedLocales.fromLanguageCode(
      kDefaultLanguage.languageCode,
    ).toLocale;
  }
}
