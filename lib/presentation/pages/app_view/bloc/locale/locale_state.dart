part of 'locale_bloc.dart';

final class LocaleState extends BaseState {
  const LocaleState({
    required this.locale,
    super.status = BlocStatus.initial,
    super.successMessage,
  });

  bool get isRtl => locale == SupportedLocales.ar.languageCode;
  final String locale;

  @override
  List<Object?> get props => [
        status,
        successMessage,
        locale,
      ];
}
