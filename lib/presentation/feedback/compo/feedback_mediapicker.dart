import 'package:flutter/material.dart';
import 'package:flutter_codes/presentation/feedback/provider/feedback_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class FeedbackMediaPicker extends HookConsumerWidget {
  const FeedbackMediaPicker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picker = ref.read(imagePickerProvider);
    final feedbackNotifier = ref.read(feedbackProvider.notifier);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.image_outlined, size: 20),
          onPressed: () async {
            final List<XFile>? pickedImages = await picker.pickMultiImage();
            if (pickedImages != null) {
              feedbackNotifier.addImages(pickedImages);
            }
          },
     
         
        ),
        IconButton(
          icon: const Icon(Icons.videocam_outlined, size: 20),
          onPressed: () async {
            final XFile? pickedVideo = await picker.pickVideo(
              source: ImageSource.gallery,
            );
            if (pickedVideo != null) {
              feedbackNotifier.addVideos([pickedVideo]);
            }
          },
          
        ),
      ],
    );
  }
}