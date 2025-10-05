import 'package:expense_tracker_lite/core/network/client/index.dart';

class EmptyModel implements BaseNetworkDeserializable<EmptyModel> {
  const EmptyModel();

  @override
  EmptyModel fromJson(Map<String, dynamic> json) {
    return const EmptyModel();
  }
}
