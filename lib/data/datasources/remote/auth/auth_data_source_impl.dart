import 'package:expense_tracker_lite/data/index.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthDataSource)
final class AuthDataSourceImpl extends BaseRemoteDataSource
    implements AuthDataSource {
  AuthDataSourceImpl({required super.network});

  @override
  Future<bool?> login({required String email, required String password}) async {
    // final Map<String, dynamic> body = {'email': email, 'password': password};
    return true;
    // return network.request<SuccessModel, SuccessModel>(
    //   RouteConfig(
    //     path: APIEndpoints.loginUrl.toFullUrl,
    //     requestType: RequestType.post,
    //     isTokenRequired: false,
    //     body: body,
    //   ),
    //   responseType: const SuccessModel(),
    // );
  }

  @override
  Future<bool?> logout() async {
    return true;
  }

  @override
  Future<bool?> checkAuthState() {
    // TODO: implement checkAuthState
    throw UnimplementedError();
  }
}
