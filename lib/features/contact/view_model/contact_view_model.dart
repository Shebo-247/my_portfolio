import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContactFormState {
  final String name;
  final String email;
  final String message;
  final bool isSubmitting;
  final bool isSubmitted;
  final String? errorMessage;

  ContactFormState({
    this.name = '',
    this.email = '',
    this.message = '',
    this.isSubmitting = false,
    this.isSubmitted = false,
    this.errorMessage,
  });

  ContactFormState copyWith({
    String? name,
    String? email,
    String? message,
    bool? isSubmitting,
    bool? isSubmitted,
    String? errorMessage,
  }) {
    return ContactFormState(
      name: name ?? this.name,
      email: email ?? this.email,
      message: message ?? this.message,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class ContactViewModel extends StateNotifier<ContactFormState> {
  ContactViewModel() : super(ContactFormState());

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updateMessage(String message) {
    state = state.copyWith(message: message);
  }

  Future<void> submitForm() async {
    if (state.name.isEmpty || state.email.isEmpty || state.message.isEmpty) {
      state = state.copyWith(errorMessage: 'Please fill in all fields');
      return;
    }

    if (!_isValidEmail(state.email)) {
      state = state.copyWith(errorMessage: 'Please enter a valid email');
      return;
    }

    state = state.copyWith(isSubmitting: true, errorMessage: null);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // In a real app, you would send this to your backend
    print('Form submitted:');
    print('Name: ${state.name}');
    print('Email: ${state.email}');
    print('Message: ${state.message}');

    state = state.copyWith(
      isSubmitting: false,
      isSubmitted: true,
    );

    // Reset form after 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    state = ContactFormState();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void reset() {
    state = ContactFormState();
  }
}

final contactViewModelProvider =
    StateNotifierProvider<ContactViewModel, ContactFormState>((ref) {
  return ContactViewModel();
});
