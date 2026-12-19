import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_dio_interceptor.dart';
import '../../domain/entities/contact_inquiry_entity.dart';
import '../../domain/repositories/contact_repository.dart';
import 'contact_state.dart';

/// Manages contact form fields and submits inquiries via [ContactRepository].
class ContactCubit extends Cubit<ContactState> {
  ContactCubit(this._contactRepository) : super(const ContactState());

  final ContactRepository _contactRepository;

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  void nameChanged(String value) => emit(
        state.copyWith(
          name: value,
          status: ContactSubmissionStatus.initial,
          clearError: true,
        ),
      );

  void emailChanged(String value) => emit(
        state.copyWith(
          email: value,
          status: ContactSubmissionStatus.initial,
          clearError: true,
        ),
      );

  void subjectChanged(String value) => emit(
        state.copyWith(
          subject: value,
          status: ContactSubmissionStatus.initial,
          clearError: true,
        ),
      );

  void messageChanged(String value) => emit(
        state.copyWith(
          message: value,
          status: ContactSubmissionStatus.initial,
          clearError: true,
        ),
      );

  Future<void> submitInquiry({required String recipientEmail}) async {
    if (state.isSubmitting) return;

    final name = state.name.trim();
    final email = state.email.trim();
    final subject = state.subject.trim();
    final message = state.message.trim();

    if (name.isEmpty) {
      _emitFailure('Please enter your name.');
      return;
    }
    if (!_emailRegex.hasMatch(email)) {
      _emitFailure('Please enter a valid email address.');
      return;
    }
    if (message.isEmpty) {
      _emitFailure('Please enter a message before sending.');
      return;
    }

    emit(
      state.copyWith(
        status: ContactSubmissionStatus.submitting,
        clearError: true,
      ),
    );

    try {
      await _contactRepository.sendInquiry(
        ContactInquiryEntity(
          name: name,
          email: email,
          subject: subject.isNotEmpty
              ? subject
              : 'Portfolio Inquiry — Prasanth K',
          message: message,
          recipientEmail: recipientEmail,
        ),
      );
      emit(
        const ContactState(status: ContactSubmissionStatus.success),
      );
    } on DioException catch (e) {
      final error = e.error;
      final message = error is NetworkException
          ? error.message
          : 'Failed to send inquiry. Please try again.';
      _emitFailure(message);
    } catch (_) {
      _emitFailure('Something went wrong. Please try again.');
    }
  }

  void _emitFailure(String message) {
    emit(
      state.copyWith(
        status: ContactSubmissionStatus.failure,
        errorMessage: message,
      ),
    );
  }
}
