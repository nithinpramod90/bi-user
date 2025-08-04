import 'dart:developer';

import 'package:brands_info/presentation/Profile/profile_screen_v1.dart';
import 'package:brands_info/presentation/bookmarks/bookmark_screen_v1.dart';
import 'package:brands_info/presentation/home/home_screen_v1.dart';
import 'package:brands_info/presentation/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainV1 extends StatefulWidget {
  final int initialTabIndex;
  const MainV1({super.key, this.initialTabIndex = 0});

  @override
  State<MainV1> createState() => _MainV1State();
}

class _MainV1State extends State<MainV1> {
  late int _selectedIndex;
  late List<Widget?> _pages;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialTabIndex;
    _pages = List<Widget?>.filled(3, null);
    _pages[_selectedIndex] = _buildPage(_selectedIndex); // Build initial page
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return HomeWidgetv1();
      case 1:
        return BookmarkScreenV1();
      case 2:
        return ProfileScreenV1();
      default:
        return SizedBox.shrink();
    }
  }

  void _onTabSelected(int index) {
    log("navigation is pressed $index");
    if (index == 1) return; // Skip, since Search is handled via Navigator
    final adjustedIndex = index > 1 ? index - 1 : index;
    if (_pages[adjustedIndex] == null) {
      _pages[adjustedIndex] = _buildPage(adjustedIndex);
    }
    setState(() => _selectedIndex = adjustedIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _pages[_selectedIndex]!,
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: NotchedBottomBar(
              selectedIndex: _selectedIndex,
              onTabSelected: _onTabSelected,
            ),
          ),
        ],
      ),
    );
  }
}

class NotchedBottomBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const NotchedBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final itemWidth = width / 4;
    final notchCenterX = itemWidth * 1.5;

    final indicatorLeft = selectedIndex >= 1
        ? (selectedIndex + 1) * itemWidth + (itemWidth - 24) / 2
        : selectedIndex * itemWidth + (itemWidth - 24) / 2;

    final icons = [
      'assets/icons/home.svg',
      null,
      'assets/icons/bookmark.svg',
      'assets/icons/profile.svg',
    ];
    final labels = [
      'Home',
      null,
      'Bookmark',
      'Profile',
    ];

    return SizedBox(
      height: 90,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _BottomBarPainter(notchCenterX: notchCenterX),
            ),
          ),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(4, (index) {
                if (index == 1) return SizedBox(width: itemWidth); // Notch slot

                return SizedBox(
                  width: itemWidth,
                  child: InkWell(
                    onTap: () => onTabSelected(index),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          icons[index]!,
                          width: 20,
                          height: 20,
                          colorFilter: ColorFilter.mode(
                            Color.fromARGB(255, 53, 52, 52),
                            BlendMode.srcIn,
                          ),
                        ),
                        Text(
                          labels[index]!,
                          style: TextStyle(
                            fontSize: 12,
                            color: const Color.fromARGB(255, 53, 52, 52),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            left: indicatorLeft,
            top: 80,
            child: Container(
              width: 24,
              height: 3,
              decoration: BoxDecoration(
                color: Colors.deepOrangeAccent,
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: notchCenterX - 30,
            child: SizedBox(
              width: 60,
              height: 60,
              child: OverflowBox(
                maxHeight: 100,
                maxWidth: 100,
                alignment: Alignment.topCenter,
                child: Material(
                  color: Colors.transparent,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      Navigator.of(context)
                          .push(_slideLeftRoute(SearchScreen()));
                    },
                    child: const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.deepOrangeAccent,
                      child: Icon(Icons.search, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBarPainter extends CustomPainter {
  final double notchCenterX;

  _BottomBarPainter({required this.notchCenterX});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final path = Path();

    const notchRadius = 38.0;
    const barHeight = 60.0;
    final offsetY = size.height - barHeight; // Shift from bottom up

    path.moveTo(0, offsetY);
    path.lineTo(notchCenterX - notchRadius - 10, offsetY);

    path.quadraticBezierTo(
      notchCenterX - notchRadius,
      offsetY,
      notchCenterX - notchRadius + 10,
      offsetY + notchRadius - 10,
    );

    path.arcToPoint(
      Offset(notchCenterX + notchRadius - 10, offsetY + notchRadius - 10),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );

    path.quadraticBezierTo(
      notchCenterX + notchRadius,
      offsetY,
      notchCenterX + notchRadius + 10,
      offsetY,
    );

    path.lineTo(size.width, offsetY);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawShadow(path, Colors.black12, 6.0, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BottomBarPainter oldDelegate) {
    return oldDelegate.notchCenterX != notchCenterX;
  }
}

// Slide Route Helper
Route _slideLeftRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeInOut;

      final tween =
          Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      final offsetAnimation = animation.drive(tween);

      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}

// Pages
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: const Center(child: Text("Search Page")),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Home Page'));
}

class BookmarksPage extends StatelessWidget {
  const BookmarksPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Bookmarks Page'));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Profile Page'));
}

// class NotchedBottomBar extends StatelessWidget {
//   final int selectedIndex;
//   final Function(int) onTabSelected;

//   const NotchedBottomBar({
//     super.key,
//     required this.selectedIndex,
//     required this.onTabSelected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final itemWidth = width / 4;
//     final notchCenterX = itemWidth * 1.5; // Notch under index 1 (Search)

//     return SizedBox(
//       height: 90,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Positioned.fill(
//             child: CustomPaint(
//               painter: _BottomBarPainter(notchCenterX: notchCenterX),
//             ),
//           ),
//           Positioned.fill(
//             top: 20,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: List.generate(4, (index) {
//                 if (index == 1) {
//                   return SizedBox(width: 30); // space for notch
//                 }
//                 final icon = [
//                   Icons.home,
//                   null,
//                   Icons.bookmark,
//                   Icons.person,
//                 ][index];

//                 return IconButton(
//                   icon: Icon(
//                     icon,
//                     size: 30,
//                     color: selectedIndex == (index > 1 ? index - 1 : index)
//                         ? Colors.deepOrangeAccent
//                         : Colors.grey,
//                   ),
//                   onPressed: () => onTabSelected(index),
//                 );
//               }),
//             ),
//           ),
//           Positioned(
//             top: 0,
//             left: notchCenterX - 30,
//             child: Material(
//               color: Colors.transparent,
//               shape: const CircleBorder(),
//               child: InkWell(
//                 customBorder: const CircleBorder(),
//                 onTap: () {
//                   Navigator.of(context)
//                       .push(_slideLeftRoute(const SearchPage()));
//                 },
//                 child: const CircleAvatar(
//                   radius: 30,
//                   backgroundColor: Colors.deepOrangeAccent,
//                   child: Icon(Icons.search, color: Colors.white),
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// class NotchedBottomBar extends StatelessWidget {
//   final int selectedIndex;
//   final Function(int) onTabSelected;

//   const NotchedBottomBar({
//     super.key,
//     required this.selectedIndex,
//     required this.onTabSelected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final itemWidth = width / 4;
//     final notchCenterX = itemWidth * 1.5;

//     final indicatorLeft = selectedIndex >= 1
//         ? (selectedIndex + 1) * itemWidth + (itemWidth - 24) / 2
//         : selectedIndex * itemWidth + (itemWidth - 24) / 2;

//     return SizedBox(
//       height: 90,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Positioned.fill(
//             child: CustomPaint(
//               painter: _BottomBarPainter(notchCenterX: notchCenterX),
//             ),
//           ),
//           Positioned(
//             top: 35,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: List.generate(4, (index) {
//                 if (index == 1) return SizedBox(width: itemWidth); // Notch slot

//                 final icon = [
//                   Icons.home,
//                   null,
//                   Icons.bookmark,
//                   Icons.person,
//                 ][index];
//                 final label = [
//                   'Home',
//                   null,
//                   'Bookmark',
//                   'Profile',
//                 ][index];
//                 return SizedBox(
//                   width: itemWidth,
//                   child: InkWell(
//                     onTap: () => onTabSelected(index),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           icon,
//                           color: Colors.grey,
//                         ),
//                         Text(
//                           label!,
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }),
//             ),
//           ),
//           // Animated indicator under the icon
//           AnimatedPositioned(
//             duration: const Duration(milliseconds: 300),
//             curve: Curves.easeInOut,
//             left: indicatorLeft,
//             top: 80, // Adjust this to sit just under the icon
//             child: Container(
//               width: 24,
//               height: 3,
//               decoration: BoxDecoration(
//                 color: Colors.deepOrangeAccent,
//                 borderRadius: BorderRadius.circular(1.5),
//               ),
//             ),
//           ),
//           // Search FAB
//           Positioned(
//             top: 0,
//             left: notchCenterX - 30,
//             child: SizedBox(
//               width: 60,
//               height: 60,
//               child: OverflowBox(
//                 maxHeight: 100,
//                 maxWidth: 100,
//                 alignment: Alignment.topCenter,
//                 child: Material(
//                   color: Colors.transparent,
//                   shape: const CircleBorder(),
//                   child: InkWell(
//                     customBorder: const CircleBorder(),
//                     onTap: () {
//                       Navigator.of(context)
//                           .push(_slideLeftRoute(const SearchPage()));
//                     },
//                     child: const CircleAvatar(
//                       radius: 30,
//                       backgroundColor: Colors.deepOrangeAccent,
//                       child: Icon(Icons.search, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
