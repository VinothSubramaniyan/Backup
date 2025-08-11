import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';


class PostScreen extends StatefulWidget {
  const PostScreen({super.key});


  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  CameraController? _cameraController;
  late List<CameraDescription> _cameras;
  bool _isRecording = false;
  XFile? videoFile;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final backCamera = cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.back,
    );
    final frontCamera = cameras.firstWhere((camera) => camera.lensDirection == CameraLensDirection.front);

    final controller = CameraController(backCamera, ResolutionPreset.high);
    await controller.initialize();

    if (mounted) {
      setState(() {
        _cameraController = controller;
      });
    }
  }


  Future<void> _startRecording() async {
    final dir = await getTemporaryDirectory();
    final filePath = path.join(dir.path, '${DateTime
        .now()
        .millisecondsSinceEpoch}.mp4');
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      await _cameraController!.startVideoRecording();
    }
    setState(() {
      _isRecording = true;
    });
  }

  Future<void> _stopRecording() async {
    if (_cameraController != null &&
        _cameraController!.value.isInitialized &&
        _cameraController!.value.isRecordingVideo) {
      await _cameraController!.stopVideoRecording();
    }    setState(() {
      _isRecording = false;
    });
    // Navigate to post-preview screen or save video to Reels
    print("Video saved at: ${videoFile?.path}");
    //Navigator.pop(context, videoFile?.path); // Send path back to previous screen

  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }


    return Scaffold(
      body: Stack(
        children: [
          CameraPreview(_cameraController!),
          Align(alignment:Alignment(100, 100),child: Icon(Icons.change_circle,size: 100,color: Colors.white,),),
          Positioned(
            bottom: 30,
            left: MediaQuery
                .of(context)
                .size
                .width / 2 - 30,
            child: FloatingActionButton(
              backgroundColor: Colors.red,
              child: Icon(_isRecording ? Icons.stop : Icons.videocam),
              onPressed: _isRecording ? _stopRecording : _startRecording,
            ),
          )
        ],
      ),
    );
  }

}


