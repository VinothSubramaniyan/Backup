import 'package:flutter/material.dart';
import 'package:pet_care/home_screen.dart';
import 'package:pet_care/tutorial_video_upload_screen.dart';
import 'package:video_player/video_player.dart';

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Column(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: MediaQuery.sizeOf(context).height * 0.12,
              decoration: BoxDecoration(color: Colors.grey),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    },
                    child: Icon(Icons.arrow_back, size: 40, color: Colors.white),
                  ),
                  Icon(Icons.search, size: 40, color: Colors.white),
                ],
              ),
            ),
            // Your other widgets can go here...
          ],
        ),
      ),

      floatingActionButton: Align(
        alignment: Alignment.bottomRight,
        child: Padding(
          padding: const EdgeInsets.all(16.0), // to keep some spacing from edges
          child: SizedBox(
            width: 70, // Increase width
            height: 70, // Increase height
            child: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TutorialVideoUploadScreen()),
                );
              },
              child: Icon(Icons.add, size: 35), // Bigger icon
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
class TutorialVideo extends StatefulWidget {

  final String filepath;
  final String UserName;
  final String Caption;
  final String Views;
  final String Date;


  const TutorialVideo({
    super.key,
    required this.filepath,
    required this.UserName,
    required this.Caption,
    required this.Views,
    required this.Date,
  });

  @override
  State<TutorialVideo> createState() => _TutorialVideoState();
}

class _TutorialVideoState extends State<TutorialVideo> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

