import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostController extends GetxController {
  CameraController? cameraController;
  RxBool isInitialized = false.obs;

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    final frontCamera = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back);
    cameraController = CameraController(frontCamera, ResolutionPreset.high);
    await cameraController!.initialize();
    isInitialized.value = true;
  }

  @override
  void onInit() {
    super.onInit();
    initCamera();
  }

  @override
  void onClose() {
    cameraController?.dispose();
    super.onClose();
  }
}
