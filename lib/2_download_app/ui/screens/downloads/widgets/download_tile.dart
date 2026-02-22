import 'package:flutter/material.dart';
import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({
    super.key,
    required this.controller,
    required this.name,
  });

  final DownloadController controller;
  final String name;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
          ),
          child: ListTile(
            title: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${controller.progress.toString()}% of completed - ${controller.download} of ${controller.ressource.size}',
            ),
            trailing: Icon(controller.iconApp(controller.status)),
            onTap: () => controller.startDownload(),
          ),
        );
      },
    );
  }
}