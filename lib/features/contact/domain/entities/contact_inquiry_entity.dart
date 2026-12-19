import 'package:equatable/equatable.dart';

/// Domain entity representing an inquiry submitted through the contact form.
class ContactInquiryEntity extends Equatable {
  const ContactInquiryEntity({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
    required this.recipientEmail,
  });

  final String name;
  final String email;
  final String subject;
  final String message;
  final String recipientEmail;

  @override
  List<Object?> get props => [name, email, subject, message, recipientEmail];
}
