import 'package:equatable/equatable.dart';

class ContactState extends Equatable {
  const ContactState({
    this.name = '',
    this.email = '',
    this.subject = '',
    this.message = '',
  });

  final String name;
  final String email;
  final String subject;
  final String message;

  ContactState copyWith({
    String? name,
    String? email,
    String? subject,
    String? message,
  }) {
    return ContactState(
      name: name ?? this.name,
      email: email ?? this.email,
      subject: subject ?? this.subject,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [name, email, subject, message];
}
