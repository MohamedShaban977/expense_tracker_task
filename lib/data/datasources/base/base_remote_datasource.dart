import 'package:expense_tracker_lite/core/network/client/network_manager.dart';

abstract base class BaseRemoteDataSource {
  const BaseRemoteDataSource({required this.network});

  final NetworkManager network;
}
