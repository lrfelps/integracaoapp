import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


class MenuComponent extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return
      Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text("Home"),
              onTap: () {
                Get.toNamed('/');
              },
            ),
            ListTile(
              title: Text("Produtos"),
              onTap: () {
                Get.toNamed('/produtos');
              },
            ),
            ListTile(
              title: Text("Lojas"),
              onTap: () {
                Get.toNamed('/lojas');
              },
            ),
          ],
        ),
      );
  }
}