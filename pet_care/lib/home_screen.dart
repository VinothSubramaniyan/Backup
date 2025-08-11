import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pet_care/ReelsScreen.dart';
import 'package:pet_care/community_screen.dart';
import 'package:pet_care/login_page.dart';
import 'package:pet_care/post_screen.dart';
import 'package:pet_care/tutorial_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<Widget> carouselItems = [
    Container(
      width: 500,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.purple,
      ),
      child: Image.asset("assets/Add-petcare.jpg",
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      )
    ),
    Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.pink,
      ),
      child: Image.asset("assets/add-1-petcare.jpg",
  width: double.infinity,
  height: double.infinity,
  fit: BoxFit.cover,
  ),
    ),
  ];

  void onCarouselChanged(int index, CarouselPageChangedReason reason) {
    // Optional: Add logic if needed when the carousel page changes
  }

  Widget HomeOptions(Name,Color color,ImageProvider imageProvider) {
    return Container(
      margin: EdgeInsets.all(12),
      width: MediaQuery.of(context).size.width * 0.40,
      height: MediaQuery.of(context).size.height * 0.23,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
      ),
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 10,),
            responsiveText(Name),
            SizedBox(height: 10),
            Image(
              image: imageProvider,
              width: 100,
              height: 100,
              fit: BoxFit.contain,
            ),
            //SizedBox(height: 10),
            //Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
       SingleChildScrollView(scrollDirection: Axis.vertical,
         child: Column(children:[
               Container(decoration:BoxDecoration(color: Color(0xFFF10069)),width:MediaQuery.sizeOf(context).width*1,height:MediaQuery.sizeOf(context).height*0.1,
            child: Padding(
              padding: const EdgeInsets.only(left: 20,top: 25),
              child: Row(
                children: [DrawerButton(color: Colors.white,),

                  Text("PetCare",style: TextStyle(color: Colors.white,fontSize: 28,fontWeight: FontWeight.bold),),
                ],
              ),
            )),
           SizedBox(height: 10,),
           Container(
             width: MediaQuery.sizeOf(context).width*.95,
             height: MediaQuery.sizeOf(context).height*.1,
             decoration: BoxDecoration(),
             child: Image.asset("assets/Add-petcare.jpg",
               width: double.infinity,
               height: double.infinity,
               fit: BoxFit.cover,
             ),
           ),
           SizedBox(height: 20,),
           Container(
             width: MediaQuery.sizeOf(context).width*.90,
           height: MediaQuery.sizeOf(context).height*.23,
             decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
           child: CarouselSlider(
               items: carouselItems,
               options: CarouselOptions(
                // height: 400,
                 aspectRatio: 16/8,
                 viewportFraction: 1,
                 initialPage: 0,
                 enableInfiniteScroll: true,
                 reverse: false,
                 autoPlay: true,
                 autoPlayInterval: Duration(seconds: 3),
                 autoPlayAnimationDuration: Duration(milliseconds: 800),
                 autoPlayCurve: Curves.fastOutSlowIn,
                 enlargeCenterPage: true,
                 enlargeFactor: 0.3,
                 onPageChanged: onCarouselChanged,
                 scrollDirection: Axis.horizontal,
               )
           )
           ),
           SizedBox(height: 25,),
           Container(
             child: SingleChildScrollView(scrollDirection: Axis.horizontal,
               child: Row(children: [SizedBox(width: 10,),
                 RoundOptions("DOG WALKER",Color(0xFFFE3BA3),AssetImage("assets/Dog-walker.png")),
                 SizedBox(width:10),
                 RoundOptions("PET SITTER",Color(0xFF8B43FF),AssetImage("assets/Pet-sitter.png")),
                 SizedBox(width:10),
                 RoundOptions("Name", Color(0xFFFBC029), AssetImage("assets/pet-friendly-1.png")),
                 SizedBox(width:10),
                 RoundOptions("PET MEDICAL RECORDS",Color(0xFFD9611C),AssetImage("assets/Pet-sitter.png")),
               ],),
             ),
           ),
           Container(
             child: SingleChildScrollView(scrollDirection: Axis.horizontal,
               child: Row(children: [SizedBox(width: 5,),
                 HomeOptions("PET-FRIENDLY MAP",Color(0xFFEB7734),AssetImage("assets/pet-friendly.png")),
                 //SizedBox(width:5,),
                 HomeOptions("PET ACCESSORIES & PRODUCTS",Color(0xFF8B43FF),AssetImage("assets/Pet-sitter.png",)),
                 //SizedBox(width:5,),
                 HomeOptions("24/7 VETERINARY   SUPPORT",Color(0xFFFB0AFF),AssetImage("assets/Dog-walker.png")),
                 //SizedBox(width:5,),
                 HomeOptions("PET MEDICAL RECORDS",Color(0xFFD9611C),AssetImage("assets/Pet-sitter.png")),
               ],),
             ),
           ),
         ]
         ),
       ),
      bottomNavigationBar: Container(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height*.1,
        decoration: BoxDecoration(color: Colors.white,),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          NavigationBarOptions("Home",Colors.white,AssetImage("assets/home.png"),(){Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));}),
          NavigationBarOptions("Reels",Colors.white,AssetImage("assets/reel-icon.png"),(){Navigator.push(context, MaterialPageRoute(builder: (context)=>ReelsScreen()));}),
            NavigationBarOptions("Post",Colors.white,AssetImage("assets/post.png"),(){Navigator.push(context, MaterialPageRoute(builder: (context)=>PostScreen()));}),
            NavigationBarOptions("Tutorial",Colors.white,AssetImage("assets/tutorial.png"),(){Navigator.push(context, MaterialPageRoute(builder: (context)=>TutorialScreen()));}),
            NavigationBarOptions("Community",Colors.white,AssetImage("assets/group.png"),(){Navigator.push(context, MaterialPageRoute(builder: (context)=>CommunityScreen()));}),
        ],),
      ),
    );
  }
  Widget responsiveText(String name) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double fontSize = name.length <= 10 ? 16 : (name.length <= 15 ? 14 : 12);

        return SizedBox(
          child: Text(
            name,
            textAlign: TextAlign.center,
            softWrap: true,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.ubuntu(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }

  Widget RoundOptions(Name,Color color,ImageProvider imageProvider) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.22,
      height: MediaQuery.of(context).size.height * 0.15,
      decoration: BoxDecoration(
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.start,
        children:[ Container(
          width: MediaQuery.of(context).size.width * 0.22,
          height: MediaQuery.of(context).size.height * 0.1,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(150),
            boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                image: imageProvider,
                width: 70,
                height: 70,
                fit: BoxFit.fitHeight,
              ),
              //SizedBox(height: 10),
              //Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            ],
          ),
        ),
          SizedBox(height: 5,),
          RoundOptionsText(Name)
    ],
      ),
    );
  }

  Widget RoundOptionsText(String name) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double fontSize =  12;

        return SizedBox(
          child: Text(
            name=name.toUpperCase(),
            textAlign: TextAlign.center,
            softWrap: true,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.ubuntu(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        );
      },
    );
  }

  Widget NavigationBarOptions(Name,Color color,ImageProvider imageProvider,VoidCallback onTap  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.2,
        height: MediaQuery.of(context).size.height * 0.1,
        decoration: BoxDecoration(
        ),
        child: Container(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children:[
                Image(
                  image: imageProvider,
                  width: 40,
                  height: 40,
                  fit: BoxFit.fitHeight,
                ),
                //SizedBox(height: 10),
                //Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              SizedBox(height: 5,),
              RoundOptionsText(Name)
            ],
          ),
        ),
      ),
    );
  }
}
