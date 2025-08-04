import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FeedbackTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final String? errorText;
  final int maxLines;
  final Widget? suffixIcons;
  final Function(String)? onChanged;
  final List<XFile>? images;
  final List<XFile>? videos;
  final Function(XFile)? onImageRemove;
  final Function(XFile)? onVideoRemove;

  const FeedbackTextField({
    Key? key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.errorText,
    this.maxLines = 1,
    this.suffixIcons,
    this.onChanged,
    this.images,
    this.videos,
    this.onImageRemove,
    this.onVideoRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 5),
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            TextFormField(
              controller: controller,
              maxLines: maxLines,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return errorText;
                }
                return null;
              },
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                errorStyle: const TextStyle(fontSize: 14),
                hintStyle: const TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                  fontSize: 16,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                      color: Color.fromARGB(255, 190, 42, 31)),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                      color: Color.fromARGB(255, 190, 42, 31)),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.only(
                  left: 12,
                  top: 12,
                  right: 100, // Make space for the icons
                  bottom: 12,
                ),
              ),
            ),
            if (suffixIcons != null)
              Positioned(
                bottom: 8,
                right: 8,
                child: suffixIcons!,
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (images != null && images!.isNotEmpty)
          _buildImageSection(),
        if (videos != null && videos!.isNotEmpty)
          _buildVideoSection(),
      ],
    );
  }

  Widget _buildImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Images:',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 65,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: images!.map((image) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.file(
                        File(image.path),
                        width: 65,
                        height: 65,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: -15,
                      right: -15,
                      child: IconButton(
                        icon: const Icon(
                          Icons.cancel,
                          color: Colors.red,
                          size: 20,
                        ),
                        onPressed: () => onImageRemove?.call(image),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildVideoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Videos:',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 65,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: videos!.map((video) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Stack(
                  children: [
                    Container(
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.grey[300],
                      ),
                      child: const Icon(
                        Icons.videocam,
                        size: 30,
                        color: Colors.grey,
                      ),
                    ),
                    Positioned(
                      top: -15,
                      right: -15,
                      child: IconButton(
                        icon: const Icon(
                          Icons.cancel,
                          color: Colors.red,
                          size: 20,
                        ),
                        onPressed: () => onVideoRemove?.call(video),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}