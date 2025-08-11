import 'package:get/get.dart';
import 'package:pet_care/Model/tutorial_model.dart';

class TutorialController extends GetxController{

 var tutorial=<Tutorial>[].obs;

 @override
  void onInit(){
   super.onInit();
 }

 void tutorialVideos(){
   tutorial.value=[Tutorial(
       videoUrl: "videoUrl",
       Caption: "Caption",
       userName: "userName",
       views: "views",
       date: "date")
   ];
 }

}