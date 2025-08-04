import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class FeedbackState {
  final String message;
  final List<XFile> images;
  final List<XFile> videos;
  final bool isLoading;
  final String? error;

  const FeedbackState({
    this.message = '',
    this.images = const [],
    this.videos = const [],
    this.isLoading = false,
    this.error,
  });

  FeedbackState copyWith({
    String? message,
    List<XFile>? images,
    List<XFile>? videos,
    bool? isLoading,
    String? error,
  }) {
    return FeedbackState(
      message: message ?? this.message,
      images: images ?? this.images,
      videos: videos ?? this.videos,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class FeedbackNotifier extends StateNotifier<FeedbackState> {
  FeedbackNotifier() : super(const FeedbackState());

  void updateMessage(String message) {
    state = state.copyWith(message: message);
  }

  void addImages(List<XFile> newImages) {
    final updatedImages = [...state.images, ...newImages];
    state = state.copyWith(images: updatedImages);
  }

  void removeImage(XFile image) {
    final updatedImages = state.images.where((img) => img.path != image.path).toList();
    state = state.copyWith(images: updatedImages);
  }

  void addVideos(List<XFile> newVideos) {
    final updatedVideos = [...state.videos, ...newVideos];
    state = state.copyWith(videos: updatedVideos);
  }

  void removeVideo(XFile video) {
    final updatedVideos = state.videos.where((vid) => vid.path != video.path).toList();
    state = state.copyWith(videos: updatedVideos);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void reset() {
    state = const FeedbackState();
  }

  Future<bool> submitFeedback() async {
    if (state.message.trim().isEmpty) {
      state = state.copyWith(error: 'Please enter your message');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      Dio dio = Dio();
      dio.options.headers["Authorization"] =
          'Basic ${base64Encode(utf8.encode('50e59afd1b9a0706e3cf5c1edd2d6c24473b2ce1:X'))}';
      dio.options.baseUrl = "https://docsapi.helpscout.net/v1/";

      FormData formData = FormData.fromMap({
        "message": state.message,
        // Uncomment when ready to use
        // "images": state.images
        //     .map((image) => MultipartFile.fromFileSync(image.path, filename: image.name))
        //     .toList(),
        // "videos": state.videos
        //     .map((video) => MultipartFile.fromFileSync(video.path, filename: video.name))
        //     .toList(),
      });

      Response response = await dio.post('/collections', data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        state = const FeedbackState();
        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          error: "Failed to submit feedback. Try again.",
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: "An error occurred. Please try again.",
      );
      return false;
    }
  }
}

final feedbackProvider = StateNotifierProvider<FeedbackNotifier, FeedbackState>((ref) {
  return FeedbackNotifier();
});

final imagePickerProvider = Provider<ImagePicker>((ref) {
  return ImagePicker();
});