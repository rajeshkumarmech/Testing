import 'package:get/get.dart';
import 'package:unittestapi/Demo/Model/User_Model.dart';
import 'package:unittestapi/Demo/Service/PostService.dart';

class PostController extends GetxController {
  final PostService service;

  PostController({PostService? service})
      : service = service ?? RealPostService();

  RxBool isLoading = false.obs;
  RxList<userapi> posts = <userapi>[].obs;
  RxString error = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading(true);
      error.value = "";
      final data = await service.fetchPosts();
      posts.assignAll(data);
    } catch (e) {
      error.value = "Network Error";
    } finally {
      isLoading(false);
    }
  }
}