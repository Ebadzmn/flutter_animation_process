import 'package:flutter/material.dart';
import 'package:flutter_animation_process/bloc/drawer_bloc.dart';
import 'package:flutter_animation_process/bloc/drawer_event.dart';
import 'package:flutter_animation_process/bloc/drawer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocDrawerPage extends StatelessWidget {
  const BlocDrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    return BlocProvider(
      create: (_) => DrawerBloc(),
      child: BlocBuilder<DrawerBloc, DrawerState>(
        builder: (context, state) {
          bool isOpen = state is DrawerOpen;

          return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(
              backgroundColor: Colors.blue,
              title: const Text("BLoC Drawer"),
              leading: IconButton(
                icon: Icon(isOpen ? Icons.close : Icons.menu),
                onPressed: () {
                  context.read<DrawerBloc>().add(ToggleDrawer());
                  if (isOpen) {
                    scaffoldKey.currentState!.closeDrawer();
                  } else {
                    scaffoldKey.currentState!.openDrawer();
                  }
                },
              ),
            ),
            drawer: Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: Colors.blue),
                    child: Text(
                      "Menu",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.home),
                    title: const Text("Home"),
                    onTap: () {
                      context.read<DrawerBloc>().add(CloseDrawer());
                      scaffoldKey.currentState!.closeDrawer();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text("Profile"),
                    onTap: () {
                      context.read<DrawerBloc>().add(CloseDrawer());
                      scaffoldKey.currentState!.closeDrawer();
                    },
                  ),
                ],
              ),
            ),
            body: const Center(child: Text("Main Page Content")),
          );
        },
      ),
    );
  }
}
