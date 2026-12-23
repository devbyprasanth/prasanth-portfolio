import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/api_error_handler.dart';
import '../../domain/entities/contact_inquiry_entity.dart';
import '../../domain/repositories/contact_repository.dart';

enum ContactSubmissionStatus { initial, submitting, success, failure }

class ContactState extends Equatable {
  const ContactState({
    this.name = '',
    this.email = '',
    this.subject = '',
    this.message = '',
    this.status = ContactSubmissionStatus.initial,
    this.errorMessage,
  });

  final String name;
  final String email;
  final String subject;
  final String message;
  final ContactSubmissionStatus status;
  final String? errorMessage;

  bool get isSubmitting => status == ContactSubmissionStatus.submitting;

  ContactState copyWith({
    String? name,
    String? email,
    String? subject,
    String? message,
    ContactSubmissionStatus? status,
    String? errorMessage,
    bool clearError = false,
  }) => ContactState(
    name: name ?? this.name,
    email: email ?? this.email,
    subject: subject ?? this.subject,
    message: message ?? this.message,
    status: status ?? this.status,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [
    name,
    email,
    subject,
    message,
    status,
    errorMessage,
  ];
}

/// Manages contact form fields and submits inquiries via [ContactRepository].
class ContactCubit extends Cubit<ContactState> {
  ContactCubit(this._contactRepository) : super(const ContactState());

  final ContactRepository _contactRepository;
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  void nameChanged(String v) => _reset(state.copyWith(name: v));
  void emailChanged(String v) => _reset(state.copyWith(email: v));
  void subjectChanged(String v) => _reset(state.copyWith(subject: v));
  void messageChanged(String v) => _reset(state.copyWith(message: v));

  void _reset(ContactState next) => emit(
    next.copyWith(status: ContactSubmissionStatus.initial, clearError: true),
  );

  void _fail(String message) => emit(
    state.copyWith(
      status: ContactSubmissionStatus.failure,
      errorMessage: message,
    ),
  );

  Future<void> submitInquiry({required String recipientEmail}) async {
    if (state.isSubmitting) return;

    final name = state.name.trim();
    final email = state.email.trim();
    final subject = state.subject.trim();
    final message = state.message.trim();

    if (name.isEmpty) return _fail('Please enter your name.');
    if (!_emailRegex.hasMatch(email)) {
      return _fail('Please enter a valid email address.');
    }
    if (message.isEmpty) return _fail('Please enter a message before sending.');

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
      emit(const ContactState(status: ContactSubmissionStatus.success));
    } catch (e) {
      _fail(ApiErrorHandler.getMessage(e));
    }
  }
}
