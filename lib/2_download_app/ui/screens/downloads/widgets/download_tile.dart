import 'package:flutter/material.dart';
import 'package:week4_observer_practice/2_download_app/ui/theme/theme.dart';

import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({
    super.key,
    required this.controller,
    required this.name
  });

  final DownloadController controller;
 // TODO
  final String name;

  @override
  Widget build(BuildContext context) {
    // TODO
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white
          ),
          child: ListTile(
            title: Text(name, style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text('60% almost complete', style: TextStyle(color: AppColors.neutralDark),),
            trailing: Icon(Icons.download),
            onTap: () {
              controller.startDownload();
            },
          ),
        );
      }
    );
  }
}
