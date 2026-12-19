import 'package:flutter_bloc/flutter_bloc.dart';

import 'contact_state.dart';

/// Manages contact form field values and builds the outgoing mailto URI.
class ContactCubit extends Cubit<ContactState> {
  ContactCubit() : super(const ContactState());

  void nameChanged(String value) => emit(state.copyWith(name: value));

  void emailChanged(String value) => emit(state.copyWith(email: value));

  void subjectChanged(String value) => emit(state.copyWith(subject: value));

  void messageChanged(String value) => emit(state.copyWith(message: value));

  /// Composes a `mailto:` link prefilled with the user's inquiry details.
  String buildMailtoUrl(String recipientEmail) {
    final trimmedName = state.name.trim();
    final trimmedEmail = state.email.trim();
    final trimmedSubject = state.subject.trim();
    final trimmedMsg = state.message.trim();

    final subject = Uri.encodeComponent(
      trimmedSubject.isNotEmpty
          ? trimmedSubject
          : 'Portfolio Inquiry — Prasanth K',
    );
    final body = Uri.encodeComponent(
      'Hi Prasanth,\n\n'
      '${trimmedMsg.isNotEmpty ? trimmedMsg : "I would like to connect regarding a Flutter Developer opportunity."}\n\n'
      'Regards,\n'
      '${trimmedName.isNotEmpty ? trimmedName : "Sender"}'
      '${trimmedEmail.isNotEmpty ? "\nEmail: $trimmedEmail" : ""}',
    );
    return 'mailto:$recipientEmail?subject=$subject&body=$body';
  }
}
