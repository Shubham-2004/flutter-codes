import 'package:flutter/material.dart';
import 'package:flutter_codes/presentation/feedback/compo/feedback_mediapicker.dart';
import 'package:flutter_codes/presentation/feedback/compo/feedback_textfield.dart';
import 'package:flutter_codes/presentation/feedback/provider/feedback_provider.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';


class FeedbackScreen extends HookConsumerWidget {
  const FeedbackScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final messageController = useTextEditingController();
    final feedbackState = ref.watch(feedbackProvider);
    final feedbackNotifier = ref.read(feedbackProvider.notifier);

    useEffect(() {
      messageController.text = feedbackState.message;
      return null;
    }, [feedbackState.message]);
    
    ref.listen<FeedbackState>(feedbackProvider, (previous, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!)),
        );
      }
    });


    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff2d9cdb),
          title: const Text(
            "Send Us Feedback",
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500, fontSize: 18),
          ),
        ),
        backgroundColor: Colors.white,
        body: feedbackState.isLoading
            ? const Center(child: CircularProgressIndicator())
            : Form(
                key: formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      FeedbackTextField(
                        label: "Your Message",
                        controller: messageController,
                        hintText: "Give us feedback",
                        errorText: feedbackState.error ?? "Please enter your message",
                        maxLines: 7,
                        suffixIcons: const FeedbackMediaPicker(),
                        images: feedbackState.images,
                        videos: feedbackState.videos,
                        onImageRemove: (image) => feedbackNotifier.removeImage(image),
                        onVideoRemove: (video) => feedbackNotifier.removeVideo(video),
                        onChanged: (value) {
                          feedbackNotifier.updateMessage(value);
                          feedbackNotifier.clearError();
                        },
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff2d9cdb),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 40),
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: const Text("Submit"),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}