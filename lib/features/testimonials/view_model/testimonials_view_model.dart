import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/features/testimonials/model/testimonial.dart';

class TestimonialsViewModel
    extends StateNotifier<AsyncValue<List<Testimonial>>> {
  TestimonialsViewModel() : super(const AsyncValue.loading()) {
    loadTestimonials();
  }

  Future<void> loadTestimonials() async {
    try {
      state = const AsyncValue.loading();
      final String response =
          await rootBundle.loadString('assets/data/testimonials.json');
      final List<dynamic> data = json.decode(response);
      final testimonials =
          data.map((json) => Testimonial.fromJson(json)).toList();
      state = AsyncValue.data(testimonials);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final testimonialsViewModelProvider =
    StateNotifierProvider<TestimonialsViewModel, AsyncValue<List<Testimonial>>>(
        (ref) {
  return TestimonialsViewModel();
});
