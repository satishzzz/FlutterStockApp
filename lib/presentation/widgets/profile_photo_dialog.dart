import 'package:flutter/material.dart';

Future<String?> showProfilePhotoDialog(BuildContext context) async {
  return showDialog<String>(
    context: context,
    builder: (context) => SimpleDialog(
      title: const Text('Change Profile Photo'),
      children: [
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'gallery'),
          child: const Text('Choose from Gallery'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'camera'),
          child: const Text('Take a Photo using Camera'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ],
    ),
  );
}
