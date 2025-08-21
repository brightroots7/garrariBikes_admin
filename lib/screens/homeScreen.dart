import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garrari_bicycle_admin/screens/allProducts.dart';
import 'package:garrari_bicycle_admin/screens/settings/settings.dart';
import 'package:garrari_bicycle_admin/screens/userManagement.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/Navigation.dart';
import '../constants/appcolors.dart';
import 'dashboardScreen.dart';
import 'orders/orders.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDrawerOpen = true;

  final List<Widget> screens = [
    Dashboardscreen(),
    Allproducts(),
    Orders(),
    Usermanagement(),
    Settings(),
  ];

  final List<DrawerItem> drawerItems = const [
    DrawerItem("assets/images/dashboard.png", 'Dashboard'),
    DrawerItem("assets/images/allProducts.png", 'All Products'),
    DrawerItem("assets/images/orders.png", 'Orders'),
    DrawerItem("assets/images/userManagement.png", 'User Management'),
    DrawerItem("assets/images/settings.png", 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [

          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: isDrawerOpen ? 250 : 60,
            decoration: BoxDecoration(
              color: Colors.black,
              // borderRadius: const BorderRadius.only(
              //   topRight: Radius.circular(16),
              //   bottomRight: Radius.circular(16),
              // ),
            ),
            child: BlocBuilder<NavigationBloc, NavigationState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Container(
                      height: 100,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      alignment: isDrawerOpen
                          ? Alignment.centerLeft
                          : Alignment.center,
                      child: isDrawerOpen
                          ? Center(
                            child: Image.asset(
                              'assets/images/garraiBicycle.png',
                              height: 60,
                            ),
                          )
                          : null,
                    ),

                    // Drawer Items
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: drawerItems.length,
                        itemBuilder: (context, index) {
                          final item = drawerItems[index];
                          final isSelected = index == state.selectedIndex;

                          return Container(
                            constraints: const BoxConstraints(
                                minHeight: 48, maxHeight: 56),
                            color:
                            isSelected ? Appcolors.yellow : Colors.black,
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: isDrawerOpen ? 16 : 8),
                              minLeadingWidth: 0,
                              leading: Image.asset(
                                item.imagePath,
                                width: 24,
                                height: 24,
                                color: isSelected
                                    ? Colors.black
                                    : Colors.white,
                              ),
                              title: isDrawerOpen
                                  ? Text(
                                item.title,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                ),
                              )
                                  : null,
                              onTap: () {
                                context
                                    .read<NavigationBloc>()
                                    .add(TabSelected(index));
                              },
                            ),
                          );
                        },
                      ),
                    ),

                    // Logout Button
                    Container(
                      constraints:
                      const BoxConstraints(minHeight: 48, maxHeight: 56),
                      color: Colors.black,
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: isDrawerOpen ? 16 : 8),
                        minLeadingWidth: 0,
                        leading: Image.asset(
                          "assets/images/logout.png",
                          width: 24,
                          height: 24,
                          color: Colors.white,
                        ),
                        title: isDrawerOpen
                            ? Text(
                          'Logout',
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 16),
                        )
                            : null,
                        onTap: () {
                          // Logout logic
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Main Content Area with AppBar
          Expanded(
            child: Column(
              children: [
                AppBar(
                  elevation: 0,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  leading: IconButton(
                    icon: Image.asset("assets/images/menu.png",height: 24,),
                    color: Colors.black,
                    onPressed: () {
                      setState(() {
                        isDrawerOpen = !isDrawerOpen;
                      });
                    },
                  ),
                  title: Text(
                    drawerItems[context.read<NavigationBloc>().state.selectedIndex].title,
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.search,size: 21,),
                      color: Colors.black,
                      tooltip: 'Search',
                      onPressed: () {

                        debugPrint("Search tapped");
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none,size: 21,),
                      color: Colors.black,
                      tooltip: 'Notifications',
                      onPressed: () {

                        debugPrint("Notification tapped");
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage('assets/images/profile.png',), // Replace with your asset path
                            radius: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "John Marks",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                ,
                Expanded(
                  child: BlocBuilder<NavigationBloc, NavigationState>(
                    builder: (context, state) {
                      return screens[state.selectedIndex];
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

  class DrawerItem {
  final String imagePath;
  final String title;

  const DrawerItem(this.imagePath, this.title);
}
