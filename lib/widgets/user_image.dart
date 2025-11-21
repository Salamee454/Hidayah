import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserImage extends StatefulWidget {
  const UserImage({super.key, required this.onPickImage});

  @override
  State<UserImage> createState() => _UserImageState();
  final void Function(File image) onPickImage;
}

class _UserImageState extends State<UserImage> {
  File? takenimage;
  File? gallerypic;
  void takePicture() async {
    final imagepicker = ImagePicker();
    final pickedImage = imagepicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );
    if (pickedImage == null) {
      return;
    }

    widget.onPickImage(takenimage!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 40, backgroundColor: Colors.grey),
        TextButton.icon(
          onPressed: () {},
          icon: Icon(Icons.image),
          label: Text(
            'Add image',
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
        ),
      ],
    );
  }
}
