
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static String KEY_COOKIE = "cookie";
  static String KEY_USER_ID = "user_id";
  static String KEY_NAME = "candidate_name";
  static String KEY_USER_NAME = "username";
  static String KEY_C_START_DT = "course_start_date";
  static String KEY_C_END_DT = "course_end_date";
  static String KEY_COURSE_ID = "course_id";
  static String KEY_ADDRESS = "address";
  static String KEY_MOBILE = "mobile";
  static String KEY_EMAIL = "email";
  static String KEY_STATUS = "status";

  late SharedPreferences _prefs;


  void storeUserDetails(Map<String,dynamic> map) async {
    _prefs = await SharedPreferences.getInstance();
    _prefs.setString(KEY_USER_ID, map['user_id'].toString());
    _prefs.setString(KEY_NAME, map['candidate_name']);
    _prefs.setString(KEY_USER_NAME, map['username'].toString());
    _prefs.setString(KEY_C_START_DT, map['course_start_date']);
    _prefs.setString(KEY_C_END_DT, map['course_end_date']);
    _prefs.setString(KEY_COURSE_ID, map['course_id'].toString());
    _prefs.setString(KEY_ADDRESS, map['address']);
    _prefs.setString(KEY_MOBILE, map['mobile'].toString());
    _prefs.setString(KEY_EMAIL, map['email']);
    _prefs.setString(KEY_STATUS, map['status'].toString());
  }

  Future<Map<String?,String?>?> getUserDetails() async {
    _prefs = await SharedPreferences.getInstance();
    Map<String?,String?> map={
      KEY_USER_ID:await _prefs.getString(KEY_USER_ID),
      KEY_NAME:await _prefs.getString(KEY_NAME),
      KEY_USER_NAME:await _prefs.getString(KEY_USER_NAME),
      KEY_C_START_DT:await _prefs.getString(KEY_C_START_DT),
      KEY_C_END_DT:await _prefs.getString(KEY_C_END_DT),
      KEY_COURSE_ID:await _prefs.getString(KEY_COURSE_ID),
      KEY_ADDRESS:await _prefs.getString(KEY_ADDRESS),
      KEY_MOBILE:await _prefs.getString(KEY_MOBILE),
      KEY_EMAIL:await _prefs.getString(KEY_EMAIL),
      KEY_STATUS:await _prefs.getString(KEY_STATUS),
    };
    return map;
  }
  void logout() async {
    _prefs = await SharedPreferences.getInstance();
    // bool hasIntroDone=_prefs.getBool(KEY_HAS_INTRO_DONE)??false;
    _prefs.clear();
    // saveHasIntroDone(hasIntroDone);
  }

}
