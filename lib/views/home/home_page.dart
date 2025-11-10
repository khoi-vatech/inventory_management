import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory_manament/views/create/item/create_item_page.dart';
import 'package:inventory_manament/views/create/user/create_user_page.dart';
import 'package:inventory_manament/views/report/report_page.dart';
import '../../utils/app_enums.dart';
import '../create/store/create_store_page.dart';
import 'home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      key: controller.scaffoldState,
      endDrawerEnableOpenDragGesture: false,
      onEndDrawerChanged: (isOpen) {
        controller.isOpened.value = isOpen;
      },
      endDrawer: Drawer(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        width: size.width,
        child: GestureDetector(
          onHorizontalDragEnd: (v) {
            // do nothing
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Obx(
                () => Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Positioned.fill(
                        child: controller.drawer.value ?? const SizedBox(),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () =>
                              controller.onConfirmCloseDrawer(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Row(
          children: [
            // ------- SIDEBAR -------
            SizedBox(
              width: 200,
              child: Obx(
                () => Column(
                  children: [
                    Expanded(
                      child: ListView(
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(20),
                            child: Text(
                              'Inventory',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ListTile(
                            title: Text(
                              MainNav.report.name,
                              style: TextStyle(
                                fontWeight:
                                    controller.focusedNav.value ==
                                        MainNav.report
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            selected:
                                controller.focusedNav.value == MainNav.report,
                            onTap: () {
                              controller.focusedNav.value = MainNav.report;
                              context.go(MainNav.report.path);
                            },
                          ),

                          ExpansionTile(
                            title: Text(MainNav.create.name),
                            initiallyExpanded: true,
                            children: [
                              ListTile(
                                title: Text(
                                  MainNav.createItem.name,
                                  style: TextStyle(
                                    fontWeight:
                                        controller.focusedNav.value ==
                                            MainNav.createItem
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                selected:
                                    controller.focusedNav.value ==
                                    MainNav.createItem,
                                onTap: () {
                                  controller.focusedNav.value =
                                      MainNav.createItem;
                                  context.go(MainNav.createItem.path);
                                },
                              ),
                              ListTile(
                                title: Text(
                                  MainNav.createUser.name,
                                  style: TextStyle(
                                    fontWeight:
                                        controller.focusedNav.value ==
                                            MainNav.createUser
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                selected:
                                    controller.focusedNav.value ==
                                    MainNav.createUser,
                                onTap: () {
                                  controller.focusedNav.value =
                                      MainNav.createUser;
                                  context.go(MainNav.createUser.path);
                                },
                              ),
                              ListTile(
                                title: Text(
                                  MainNav.createStore.name,
                                  style: TextStyle(
                                    fontWeight:
                                        controller.focusedNav.value ==
                                            MainNav.createStore
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                selected:
                                    controller.focusedNav.value ==
                                    MainNav.createStore,
                                onTap: () {
                                  controller.focusedNav.value =
                                      MainNav.createStore;
                                  context.go(MainNav.createStore.path);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Divider(),
                    ListTile(
                      title: const Text('Logout'),
                      leading: const Icon(Icons.logout),
                      onTap: () {
                        controller.logout(context);
                      },
                    ),
                  ],
                ),
              ),
            ),

            const VerticalDivider(width: 1),

            // ------- CONTENT -------
            Expanded(
              child: Obx(
                () => IndexedStack(
                  index: controller.focusedNav.value.bodyIndex,
                  children: const [
                    ReportPage(), // 0
                    CreateItemPage(), // 1
                    CreateStorePage(), // 2
                    CreateUserPage(), // 3
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
