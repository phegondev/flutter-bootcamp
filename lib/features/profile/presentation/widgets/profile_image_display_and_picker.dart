import 'dart:developer';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';


class ProfileImageDisplayAndPicker extends StatefulWidget {
  final String? imagePath;
  final Function(File) onImagePicked;

  const ProfileImageDisplayAndPicker({
    super.key,
    this.imagePath,
    required this.onImagePicked,
  });

  @override
  State<ProfileImageDisplayAndPicker> createState() =>
      _ProfileImageDisplayAndPickerState();
}

class _ProfileImageDisplayAndPickerState
    extends State<ProfileImageDisplayAndPicker> {
  File? _newlyPickedFile;

  Future<void> _pickImage() async {
    log("Inside pick image");
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      log("file is: , $file ");
      setState(() {
        _newlyPickedFile = file;
        log('newly oicked file is: $_newlyPickedFile');
      });
      widget.onImagePicked(file);

      log("file is: , $file ");
      
    }
  }



  ImageProvider? _getDisplayImage() {
    if (_newlyPickedFile != null) {
      return FileImage(_newlyPickedFile!);
    }

    if (widget.imagePath != null && widget.imagePath!.isNotEmpty) {
      if (widget.imagePath!.startsWith('http')) {
        return NetworkImage(widget.imagePath!);
      } else {
        return FileImage(File(widget.imagePath!));
      }
    }
    log("Inside get display image");

    return null;
  }



  @override
  Widget build(BuildContext context) {

    final imageProvider = _getDisplayImage();


    return GestureDetector(
      onTap: _pickImage,
      child: Stack(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.grey[200],
            backgroundImage: imageProvider,
            // Shows a person icon only if no image provider is found
            child: imageProvider == null
                ? const Icon(Icons.person, size: 60, color: Colors.grey)
                : null,
          ),
          // A decorative floating action button style icon for "Edit"
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 20,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
