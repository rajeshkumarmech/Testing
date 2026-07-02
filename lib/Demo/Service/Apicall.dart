import 'package:dio/dio.dart';
import 'package:unittestapi/Demo/Const_ApiUrl/ApiUrl.dart';

class Apicall {
  final Dio dio = Dio();
  //Apiurl apiurl = Apiurl();
  Future<Response> getUserData() async {
    try {
      final response = await dio.get(Apiurl.userpostApi);
      return response;
    } catch (e) {
      throw Exception('Failed to load user data: $e');
    }
  }
}
