import 'package:brands_info/main.dart';
import 'package:brands_info/presentation/location/location_screen_v1.dart';
import 'package:brands_info/presentation/ps_list/ps_list_controller.dart';
import 'package:brands_info/presentation/ps_list/widgets/each_ps_tablet.dart';
import 'package:brands_info/presentation/ps_list/widgets/each_ps_widget.dart';
import 'package:brands_info/presentation/ps_list/widgets/fliter_chips.dart';
import 'package:brands_info/presentation/ps_list/widgets/skeleton_ps_list_widget.dart';
import 'package:brands_info/presentation/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class PSListScreen extends StatefulWidget {
  final String searchquery;
  const PSListScreen({super.key, required this.searchquery});

  @override
  State<PSListScreen> createState() => _PSListScreenState();
}

class _PSListScreenState extends State<PSListScreen> with RouteAware {
  late final RestaurantController controller;

  @override
  void initState() {
    super.initState();
    Get.create<RestaurantController>(() => RestaurantController());
    controller = Get.find<RestaurantController>();
    if (widget.searchquery.isNotEmpty) {
      controller.updateSearch(widget.searchquery);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    controller.locationChangeCallback();
  }

  Route _createSlideRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => SearchScreen(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: Curves.easeInOut));
        final offsetAnimation = animation.drive(tween);
        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }

  void _navigateToSearch(BuildContext context) {
    Navigator.of(context).push(_createSlideRoute());
  }

  Widget _buildSectionHeader(String title, int count, {Color? color}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color?.withOpacity(0.1) ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        // border: Border.left(
        //   width: 4,
        //   color: color ?? Colors.grey.shade400,
        // ),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.ubuntu(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: color ?? Colors.grey.shade700,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color ?? Colors.grey.shade400,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessList(List<dynamic> businesses, bool isTablet) {
    if (businesses.isEmpty) return const SizedBox.shrink();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: businesses.length,
      itemBuilder: (context, index) {
        final restaurant = businesses[index];
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: isTablet ? 12 : 8,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(),
              child: isTablet
                  ? TabletRestaurantCard(restaurant: restaurant)
                  : RestaurantCard(restaurant: restaurant),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: const Icon(
          Icons.search,
          color: Colors.black,
        ),
        onPressed: () => _navigateToSearch(context),
      ),
      backgroundColor: Colors.indigo.shade50,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Location selector
              Row(
                children: [
                  Image.asset(
                    "assets/images/bi_name_logo.png",
                    height: 20,
                  ),
                  const Spacer(),
                  Obx(() => GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(PageRouteBuilder(
                            pageBuilder:
                                (context, animation, secondaryAnimation) =>
                                    LocationScreenV1(),
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0);
                              const end = Offset.zero;
                              final tween = Tween(begin: begin, end: end)
                                  .chain(CurveTween(curve: Curves.ease));
                              return SlideTransition(
                                  position: animation.drive(tween),
                                  child: child);
                            },
                          ));
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.location_on, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              controller.appCtrl.location.value.isEmpty
                                  ? "Select Location"
                                  : controller.appCtrl.location.value,
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 46, 45, 45),
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),

              SizedBox(height: 2.h),

              Text(
                "Popular Business",
                style: GoogleFonts.ubuntu(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 1.h),

              // Filter chips
              FilterChipsWidget(controller: controller),

              SizedBox(height: 2.h),

              // Restaurant list with sections
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value ||
                      controller.isLoading1.value) {
                    return SkeletonPsList();
                  } else if (controller.errorMessage.value.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline,
                              size: 48, color: Colors.grey),
                          const SizedBox(height: 16),
                          Text(
                            controller.errorMessage.value,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => controller.fetchRestaurants(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  } else if (controller.restaurants.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'No results found',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return RefreshIndicator(
                      onRefresh: () => controller.fetchRestaurants(),
                      child: NotificationListener<ScrollNotification>(
                        onNotification: (ScrollNotification scrollInfo) {
                          //joel did not added pagination we we get the data looped what why this part is commented//
                          // if (!controller.isPaginating.value &&
                          //     controller.hasMore.value &&
                          //     scrollInfo.metrics.pixels ==
                          //         scrollInfo.metrics.maxScrollExtent) {
                          //   controller.paginatefetchRestaurants();
                          // }
                          return false;
                        },
                        child: Obx(() {
                          final isTablet =
                              MediaQuery.of(context).size.width >= 600;

                          // Get sectioned data from controller
                          final exactMatches = controller.exactMatches;
                          final relatedMatches = controller.relatedMatches;
                          final others = controller.others;

                          return SingleChildScrollView(
                            padding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: isTablet ? 12 : 0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Exact Matches Section
                                if (exactMatches.isNotEmpty) ...[
                                  _buildSectionHeader(
                                    "Exact Matches",
                                    exactMatches.length,
                                    color: Colors.green,
                                  ),
                                  _buildBusinessList(exactMatches, isTablet),
                                  const SizedBox(height: 16),
                                ],

                                // Related Matches Section
                                if (relatedMatches.isNotEmpty) ...[
                                  _buildSectionHeader(
                                    "Related Matches",
                                    relatedMatches.length,
                                    color: Colors.orange,
                                  ),
                                  _buildBusinessList(relatedMatches, isTablet),
                                  const SizedBox(height: 16),
                                ],

                                // Others Section
                                if (others.isNotEmpty) ...[
                                  _buildSectionHeader(
                                    "Other Suggestions",
                                    others.length,
                                    color: Colors.blue,
                                  ),
                                  _buildBusinessList(others, isTablet),
                                ],

                                // Pagination loader
                                if (controller.isPaginating.value)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 24),
                                    child: Center(
                                        child: CircularProgressIndicator()),
                                  ),
                              ],
                            ),
                          );
                        }),
                      ),
                    );
                  }
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
