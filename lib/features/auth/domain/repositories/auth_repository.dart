abstract class AuthRepository{
  Future<Map<String, dynamic>> Login(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> GetBanner(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> GetCourselist(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> Getchapterlist(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> GetCoursemateriallist(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> GetNotificationlist(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> GetFcm(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> getTopic(dynamic body, [Map<String, String> raw_data]);
  Future<Map<String, dynamic>> getSubTopic(dynamic body, [Map<String, String> raw_data]);

}