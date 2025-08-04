import 'package:brands_info/bindings/api_binding.dart';
// import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/Profile/business_promotion_screen_v1.dart';
// import 'package:brands_info/presentation/Profile/profile_conroller.dart';
import 'package:brands_info/presentation/location/location_screen_v1.dart';
import 'package:brands_info/presentation/login/login_screen_v2.dart';
// import 'package:brands_info/utils/secure_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

// class ProfileScreenV1 extends StatelessWidget {
//   const ProfileScreenV1({
//     super.key,
//   });

//   void _showLogoutConfirmation(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext ctx) {
//         return Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text(
//                 "Are you sure you want to logout?",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.grey[300],
//                       ),
//                       onPressed: () => Navigator.pop(ctx),
//                       child: const Text("Cancel",
//                           style: TextStyle(color: Colors.black)),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () async {
//                         await SecureStorage.clearSession();
//                         Get.offAll(() => LoginWidgetV2());
//                       },
//                       child: const Text("Logout"),
//                     ),
//                   ),
//                 ],
//               )
//             ],
//           ),
//         );
//       },
//     );
//   }

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.all(15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Profile",
//               style: GoogleFonts.roboto(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 32),
//             Column(
//               children: [
//                 Text(
//                   "Nazarene",
//                   style: GoogleFonts.roboto(
//                       fontSize: 18, fontWeight: FontWeight.w500),
//                 ),
//                 Text(
//                   "6381590323",
//                   style: GoogleFonts.roboto(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                       color: const Color.fromARGB(160, 158, 158, 158)),
//                 )
//               ],
//             ),
//             const SizedBox(height: 10),
//             Container(
//                 width: double.infinity, height: 1, color: Colors.grey[300]),
//             const SizedBox(height: 32),

//             // Location row (static)

//             InkWell(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   CupertinoPageRoute(
//                     builder: (_) => LocationScreenV1(
//                       issearched: false,
//                     ),
//                   ),
//                 );
//               },
//               child: Row(
//                 children: [
//                   const Icon(Icons.location_on, size: 16),
//                   const SizedBox(width: 4),
//                   Expanded(
//                     child: Text(
//                       "Location",
//                       style: GoogleFonts.roboto(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: const Color.fromARGB(255, 46, 45, 45)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 15),

//             // Add your business row
//             InkWell(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   CupertinoPageRoute(
//                     builder: (_) => const ListBusinessPage(),
//                   ),
//                 );
//               },
//               child: Row(
//                 children: [
//                   const Icon(Icons.add_business, size: 16),
//                   const SizedBox(width: 4),
//                   Expanded(
//                     child: Text(
//                       "Add Your Business",
//                       style: GoogleFonts.roboto(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: const Color.fromARGB(255, 46, 45, 45)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             Container(
//                 width: double.infinity, height: 1, color: Colors.grey[300]),
//             const SizedBox(height: 32),

//             // Logout row
//             InkWell(
//               onTap: () => _showLogoutConfirmation(context),
//               child: Row(
//                 children: [
//                   const Icon(
//                     Icons.logout,
//                     size: 14,
//                     color: Colors.redAccent,
//                   ),
//                   const SizedBox(width: 4),
//                   Expanded(
//                     child: Text(
//                       "Logout",
//                       style: GoogleFonts.roboto(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.redAccent),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }
// }

class ProfileScreenV1 extends StatelessWidget {
  // final ProfileConroller authController = ProfileConroller();
  final AppController authController = Get.find<AppController>();

  ProfileScreenV1({super.key});

  void _showLogoutConfirmation(BuildContext context, AppController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext ctx) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Are you sure you want to logout?",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text("Cancel",
                          style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        controller.logout();
                      },
                      child: const Text("Logout"),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Obx(() {
            final loggedIn = authController.isLoggedIn.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Profile",
                    style: GoogleFonts.roboto(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                // if (loggedIn)
                //   Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(authController.name.value,
                //           style: GoogleFonts.roboto(
                //               fontSize: 18, fontWeight: FontWeight.w500)),
                //       Text(authController.phone.value,
                //           style: GoogleFonts.roboto(
                //               fontSize: 12, color: Colors.grey)),
                //       const SizedBox(height: 20),
                //       Container(
                //           width: double.infinity,
                //           height: 1,
                //           color: Colors.grey[300]),
                //     ],
                //   ),
                // const SizedBox(height: 20),
                InkWell(
                  onTap: () => Navigator.push(context,
                      CupertinoPageRoute(builder: (_) => LocationScreenV1())),
                  child: _buildRow(Icons.location_on, "Location"),
                ),
                const SizedBox(height: 15),
                InkWell(
                  onTap: () => Navigator.push(
                      context,
                      CupertinoPageRoute(
                          builder: (_) => const ListBusinessPage())),
                  child: _buildRow(Icons.add_business, "Add Your Business"),
                ),
                const SizedBox(height: 20),
                Container(
                    width: double.infinity, height: 1, color: Colors.grey[300]),
                const SizedBox(height: 20),
                if (loggedIn)
                  InkWell(
                    onTap: () =>
                        _showLogoutConfirmation(context, authController),
                    child: _buildRow(Icons.logout, "Logout",
                        color: Colors.redAccent),
                  )
                else
                  InkWell(
                    onTap: () => Get.to(() => LoginWidgetV2()),
                    child: _buildRow(Icons.login, "Login",
                        color: Colors.deepOrange),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildRow(IconData icon, String title, {Color color = Colors.black}) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
