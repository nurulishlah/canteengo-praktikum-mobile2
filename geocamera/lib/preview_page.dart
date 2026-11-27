import 'dart:io';

import 'package:material_ui/material_ui.dart';

class PreviewPage extends StatelessWidget {
  const PreviewPage({super.key, required this.imageFile});
  final File imageFile;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    body: Center(
      child: Hero(tag: 'foto_hasil', child: Image.file(imageFile)),
    ),
  );
}
