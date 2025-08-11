import 'package:get/get.dart';

import '../Model/reel_model.dart';

class ReelController extends GetxController {
  var reels = <Reel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadStaticReels();
  }

  void loadStaticReels() {
    reels.value = [
      Reel(
        videoUrl: "assets/Reels/video1.mp4",
        caption: "Exploring the city!",
        username: "Vinoth",
        userImage: "assets/reel-icon.png",
      ),
      Reel(
        videoUrl: "assets/Reels/video2.mp4",
        caption: "Cute pet moment 🐶",
        username: "Anu",
        userImage: "assets/reel-icon.png",
      ),
      Reel(
        videoUrl: "assets/Reels/video4.mp4",
        caption: "Cute pet moment 🐶",
        username: "Anu",
        userImage: "assets/reel-icon.png",
      ),
      Reel(
        videoUrl: "assets/Reels/video5.mp4",
        caption: "Cute pet moment 🐶",
        username: "Anu",
        userImage: "assets/reel-icon.png",
      ),

    ];
  }
}
