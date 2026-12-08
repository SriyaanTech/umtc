import 'dart:convert';
import 'dart:io';
// import 'package:alice/alice.dart';
import 'package:umtc/core/dialog_helper.dart';
import 'package:umtc/features/auth/domain/model/BatchModel.dart';
import 'package:umtc/injector.dart';
import 'package:http/http.dart' as http;
// import 'package:alice/core/alice_http_extensions.dart';
import 'package:umtc/main.dart';
import '../../../../common/utils/log_utils.dart';

part 'AuthDataSource.g.dart';

abstract class AuthDataSource {
  factory AuthDataSource(http.Client httpClient, {String baseUrl}) =
      _AuthDataSource;

  Future<Map<String, dynamic>> Login(var _body,
  [Map<String, String>? formFields]);

  Future<Map<String, dynamic>> GetBanner(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> GetCourselist(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> Getchapterlist(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> GetCoursemateriallist(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> GetNotificationlist(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> GetFcm(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> getTopic(var _body,[Map<String, String>? formFields]);
  Future<Map<String, dynamic>> getSubTopic(var _body,[Map<String, String>? formFields]);
}
