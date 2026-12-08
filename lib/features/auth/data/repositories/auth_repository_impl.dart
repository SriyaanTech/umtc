import 'dart:convert';

import 'package:umtc/common/utils/NetworkInfo.dart';
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository{
  final NetworkInfo networkInfo;
  final AuthDataSource authDataSource;


  AuthRepositoryImpl(this.networkInfo, this.authDataSource);

  @override
  Future<Map<String, dynamic>> Login(body,
      [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.Login(body,formFields);
    } else {
        return {};
    }
  }

  @override
  Future<Map<String, dynamic>> GetBanner(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.GetBanner(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> GetCourselist(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.GetCourselist(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> Getchapterlist(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.Getchapterlist(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> GetCoursemateriallist(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.GetCoursemateriallist(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> GetNotificationlist(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.GetNotificationlist(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> GetFcm(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.GetFcm(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> getTopic(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.getTopic(body,formFields);
    } else {
      return {};
    }
  }
  @override
  Future<Map<String, dynamic>> getSubTopic(body, [Map<String, String>? formFields])async {
    bool network = await networkInfo.isConnected;
    if (network) {
      // var _body = jsonEncode({"sCode": '2', "dtOffSet": 330, "cPlatForm": 'M'});
      return authDataSource.getSubTopic(body,formFields);
    } else {
      return {};
    }
  }


}