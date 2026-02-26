import '../../domain/entities/session.dart';

class SessionModel extends Session {
  const SessionModel({required super.accessToken});

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(accessToken: json['token'] as String);
  }

  Map<String, dynamic> toJson() {
    return {'token': accessToken};
  }
}
