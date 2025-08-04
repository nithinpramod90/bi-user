import 'package:flutter/material.dart';

// class NotificationScreenV1 extends StatelessWidget {
//   const NotificationScreenV1({super.key});

//   final List<Map<String, dynamic>> notifications = const [
//     {
//       'icon': Icons.star_border,
//       'title': 'Profile Completion Bonus',
//       'message': 'You earned 15 points for completing your business profile',
//       'time': '2 min ago',
//       'isNew': true,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.subscriptions_outlined,
//       'title': 'New Subscription Activated',
//       'message':
//           'Premium plan successfully activated. Enjoy your new features!',
//       'time': '1 hour ago',
//       'isNew': false,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.warning_amber_outlined,
//       'title': 'Security Alert',
//       'message': 'New login detected from Chrome on Windows',
//       'time': '5 hours ago',
//       'isNew': true,
//       'highlight': true,
//     },
//     {
//       'icon': Icons.star,
//       'title': 'Your Business Reached 1K Views',
//       'message':
//           'Congratulations! Your profile was viewed 1,000 times this week',
//       'time': '1 day ago',
//       'isNew': false,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.receipt_long,
//       'title': 'Payment Receipt',
//       'message': 'Your invoice #INV-2023-05-15 for \$29.99 has been paid',
//       'time': '2 days ago',
//       'isNew': false,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.mail_outline,
//       'title': 'Profile Incomplete',
//       'message': 'Complete 3 more sections to boost your visibility by 40%',
//       'time': '3 days ago',
//       'isNew': true,
//       'highlight': true,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Notifications'),
//         bottom: const PreferredSize(
//           preferredSize: Size.fromHeight(40),
//           child: TabBarWidget(),
//         ),
//       ),
//       body: ListView.builder(
//         itemCount: notifications.length,
//         itemBuilder: (context, index) {
//           final notification = notifications[index];
//           return Container(
//             color: notification['highlight']
//                 ? const Color(0xFFF5F9FF)
//                 : Colors.white,
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFF5F6FA),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Icon(notification['icon'], color: Colors.black87),
//                 ),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         notification['title'],
//                         style: const TextStyle(
//                             fontSize: 16, fontWeight: FontWeight.w600),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         notification['message'],
//                         style: const TextStyle(
//                             fontSize: 14, color: Colors.black54),
//                       ),
//                       const SizedBox(height: 6),
//                       Row(
//                         children: [
//                           Text(
//                             notification['time'],
//                             style: const TextStyle(
//                                 fontSize: 12, color: Colors.black45),
//                           ),
//                           const SizedBox(width: 10),
//                           if (notification['isNew'])
//                             const Text(
//                               'New',
//                               style:
//                                   TextStyle(fontSize: 12, color: Colors.blue),
//                             ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class TabBarWidget extends StatelessWidget {
//   const TabBarWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 40,
//       color: Colors.white,
//       child: Row(
//         children: [
//           Expanded(
//             child: Center(
//               child: Text(
//                 'All',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Center(
//               child: Text(
//                 'Unread',
//                 style: TextStyle(color: Colors.grey[600]),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class NotificationScreenV1 extends StatelessWidget {
//   const NotificationScreenV1({super.key});

//   static final List<Map<String, dynamic>> allNotifications = [
//     {
//       'icon': Icons.star_border,
//       'title': 'Profile Completion Bonus',
//       'message': 'You earned 15 points for completing your business profile',
//       'time': '2 min ago',
//       'isNew': true,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.subscriptions_outlined,
//       'title': 'New Subscription Activated',
//       'message':
//           'Premium plan successfully activated. Enjoy your new features!',
//       'time': '1 hour ago',
//       'isNew': false,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.warning_amber_outlined,
//       'title': 'Security Alert',
//       'message': 'New login detected from Chrome on Windows',
//       'time': '5 hours ago',
//       'isNew': true,
//       'highlight': true,
//     },
//     {
//       'icon': Icons.star,
//       'title': 'Your Business Reached 1K Views',
//       'message':
//           'Congratulations! Your profile was viewed 1,000 times this week',
//       'time': '1 day ago',
//       'isNew': false,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.receipt_long,
//       'title': 'Payment Receipt',
//       'message': 'Your invoice #INV-2023-05-15 for \$29.99 has been paid',
//       'time': '2 days ago',
//       'isNew': false,
//       'highlight': false,
//     },
//     {
//       'icon': Icons.mail_outline,
//       'title': 'Profile Incomplete',
//       'message': 'Complete 3 more sections to boost your visibility by 40%',
//       'time': '3 days ago',
//       'isNew': true,
//       'highlight': true,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final unreadNotifications =
//         allNotifications.where((n) => n['isNew'] == true).toList();

//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Notifications'),
//           bottom: const TabBar(
//             tabs: [
//               Tab(text: 'All'),
//               Tab(text: 'Unread'),
//             ],
//             indicatorColor: Colors.blue,
//             labelColor: Colors.blue,
//             unselectedLabelColor: Colors.grey,
//           ),
//         ),
//         body: TabBarView(
//           children: [
//             NotificationList(notifications: allNotifications),
//             NotificationList(notifications: unreadNotifications),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class NotificationList extends StatelessWidget {
//   final List<Map<String, dynamic>> notifications;
//   const NotificationList({super.key, required this.notifications});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: notifications.length,
//       itemBuilder: (context, index) {
//         final notification = notifications[index];
//         return Container(
//           color: notification['highlight']
//               ? const Color(0xFFF5F9FF)
//               : Colors.white,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 margin: const EdgeInsets.only(right: 12),
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFF5F6FA),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(notification['icon'], color: Colors.black87),
//               ),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       notification['title'],
//                       style: const TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w600),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       notification['message'],
//                       style:
//                           const TextStyle(fontSize: 14, color: Colors.black54),
//                     ),
//                     const SizedBox(height: 6),
//                     Row(
//                       children: [
//                         Text(
//                           notification['time'],
//                           style: const TextStyle(
//                               fontSize: 12, color: Colors.black45),
//                         ),
//                         const SizedBox(width: 10),
//                         if (notification['isNew'])
//                           const Text(
//                             'New',
//                             style: TextStyle(fontSize: 12, color: Colors.blue),
//                           ),
//                       ],
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
class NotificationScreenV1 extends StatelessWidget {
  const NotificationScreenV1({super.key});

  static final List<Map<String, dynamic>> allNotifications = []; // Now empty

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: allNotifications.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_off_outlined,
                        size: 80, color: Colors.grey),
                    SizedBox(height: 20),
                    Text(
                      'No notifications yet',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'You’ll see notifications here as they arrive. Stay tuned!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              itemCount: allNotifications.length,
              itemBuilder: (context, index) {
                final notification = allNotifications[index];
                return Container(
                  color: notification['highlight']
                      ? const Color(0xFFF5F9FF)
                      : Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F6FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:
                            Icon(notification['icon'], color: Colors.black87),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notification['title'],
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              notification['message'],
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black54),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text(
                                  notification['time'],
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black45),
                                ),
                                const SizedBox(width: 10),
                                if (notification['isNew'])
                                  const Text(
                                    'New',
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.blue),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}
