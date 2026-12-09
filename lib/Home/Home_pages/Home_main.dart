import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Notification%20Pages/Notification_Page.dart';
import 'package:memorial_moments/Home/Home_pages/Controller_List.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';
import 'package:memorial_moments/utils/App_Images/App_Images.dart';

class HomeMain extends StatelessWidget {
  HomeMain({super.key});
  final ControllerList controller = Get.put(ControllerList());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.blue_100,
      appBar: AppBar(
        backgroundColor: AppColor.blue_100,
        title: Image.asset(AppImages.Appbat_image, height: 40, width: 250),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(onPressed: (){
              Get.to(NotificationPage());
            }, icon: Icon(Icons.notification_add) ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Column(
            children: [
              SizedBox(height: 20,),
              Container(
                height: 50,
                // color: AppColor.white,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColor.white
                ),
                child: Center(
                  child: Obx(
                      () => SingleChildScrollView(
                        child: Row(
                          children: List.generate(controller.items.length, (index) {
                            final isSelected = controller.selectedIndex.value == index;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () => controller.selectItem(index),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    // color: isSelected
                                    //     ? AppColor.blue_600
                                    //     : Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    controller.items[index],
                                    style: TextStyle(
                                      color: isSelected
                                          ? AppColor.blue_600
                                          : AppColor.black_600,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                ),
                ),
              SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Obx(
                    () => Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: controller.valuse[controller.selectedIndex.value],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class HomeMain extends StatefulWidget {
//   const HomeMain({super.key});
//
//   @override
//   State<HomeMain> createState() => _BasicNumberListScreenState();
// }
//
// class _BasicNumberListScreenState extends State<HomeMain> {
//   final List<String> status = ["All", "post", "product", "category",'messages'];
//   int selectedIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Basic List State')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               const SizedBox(height: 20),
//
//               // ২. হরিজন্টাল লিস্ট ভিউ
//               SizedBox(
//                 height: 30,
//                 width: double.infinity,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount:status.length,
//                   itemBuilder: (context, index) {
//                     final bool isSelected = selectedIndex == index;
//                     return GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           selectedIndex = index;
//                         });
//                       },
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 4,
//                         ),
//                         margin: EdgeInsets.symmetric(horizontal: 10),
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: isSelected ? Colors.blue : Colors.white,
//                         ),
//                         child: Text(
//                           status[index],
//                           style: TextStyle(
//                             color: isSelected ? Colors.white : Colors.black,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//
//               const SizedBox(height: 30),
//
//               // ৪. স্ক্রিনে দেখানো যে এখন কোনটা সিলেক্ট আছে
//               if (selectedIndex == 0)
//                 SizedBox(
//                   height: 500,
//                   child: ListView.builder(
//                     itemCount: 10,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         height: 50,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         margin: EdgeInsets.symmetric(vertical: 8),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Colors.green,
//                         ),
//                         child:Text("abc"),
//                       );
//                     },
//                   ),
//                 ),
//
//               if (selectedIndex == 1)
//                 SizedBox(
//                   height: 500,
//                   child: ListView.builder(
//                     itemCount: 5,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         height: 50,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         margin: EdgeInsets.symmetric(vertical: 8),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Colors.red,
//                         ),
//                         child: Text("abc"),
//                       );
//                     },
//                   ),
//                 ),
//               if (selectedIndex == 2)
//                 SizedBox(
//                   height: 500,
//                   child: ListView.builder(
//                     itemCount: 3,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         height: 50,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         margin: EdgeInsets.symmetric(vertical: 8),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Colors.orange,
//                         ),
//                         child: Text("abc"),
//                       );
//                     },
//                   ),
//                 ),
//               if (selectedIndex == 3)
//                 SizedBox(
//                   height: 500,
//                   child: ListView.builder(
//                     itemCount: 2,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         height: 50,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         margin: EdgeInsets.symmetric(vertical: 8),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Colors.pink,
//                         ),
//                         child: Text("abc"),
//                       );
//                     },
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
