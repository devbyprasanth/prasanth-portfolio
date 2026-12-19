import 'package:equatable/equatable.dart';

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
  }) {
    return ContactState(
      name: name ?? this.name,
      email: email ?? this.email,
      subject: subject ?? this.subject,
      message: message ?? this.message,
      status: status ?? this.status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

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
