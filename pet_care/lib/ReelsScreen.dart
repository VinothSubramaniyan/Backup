import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/home_screen.dart';
import 'package:video_player/video_player.dart';

import 'Controller/reel_controller.dart';


class ReelsScreen extends StatelessWidget {
  final ReelController controller = Get.put(ReelController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        return PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: controller.reels.length,
          itemBuilder: (context, index) {
            final reel = controller.reels[index];
            return ReelItem(
              videoPath: reel.videoUrl,
              username: reel.username,
              caption: reel.caption,
              userImage: reel.userImage,
            );
          },
        );
      }),
    );
  }
}

class ReelItem extends StatefulWidget {
  final String videoPath;
  final String caption;
  final String username;
  final String userImage;

  const ReelItem({
    super.key,
    required this.videoPath,
    required this.caption,
    required this.username,
    required this.userImage,
  });

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        _videoController.setLooping(true);
        _videoController.play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _videoController.value.isInitialized
            ? VideoPlayer(_videoController)
            : Center(child: CircularProgressIndicator(color: Colors.white)),
        Positioned(
            right:20,
            top: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [GestureDetector(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));},child: Icon(Icons.exit_to_app))],
            )),
        Positioned(
          left: 16,
          bottom: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(backgroundImage: AssetImage(widget.userImage)),
                  const SizedBox(width: 8),
                  Text("@${widget.username}", style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
              const SizedBox(height: 4),
              Text(widget.caption, style: TextStyle(color: Colors.white, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }
}
