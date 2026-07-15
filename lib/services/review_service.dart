class ReviewService {
  ReviewService._();

  // TODO: Integrate actual rating submission API in future
  static Future<bool> submitReview({
    required double rating,
    required String reviewText,
  }) async {
    // Simulate network latency
    await Future.delayed(const Duration(milliseconds: 1000));
    return true;
  }
}
