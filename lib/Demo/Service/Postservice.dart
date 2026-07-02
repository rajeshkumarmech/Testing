import 'package:unittestapi/Demo/Model/User_Model.dart';
import 'package:unittestapi/Demo/Service/Apicall.dart';

abstract class PostService {
  Future<List<userapi>> fetchPosts();
}

class RealPostService implements PostService {
  final Apicall apicall;

  RealPostService({Apicall? apicall}) : apicall = apicall ?? Apicall();

  @override
  Future<List<userapi>> fetchPosts() async {
    final response = await apicall.getUserData();
    final List data = response.data as List;
    return data.map<userapi>((json) => userapi.fromJson(json)).toList();
  }
}