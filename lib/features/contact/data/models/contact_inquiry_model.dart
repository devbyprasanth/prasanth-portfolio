import '../../domain/entities/contact_inquiry_entity.dart';

/// Data transfer model serializing [ContactInquiryEntity] for the n8n webhook.
class ContactInquiryModel extends ContactInquiryEntity {
  const ContactInquiryModel({
    required super.name,
    required super.email,
    required super.subject,
    required super.message,
    required super.recipientEmail,
  });

  factory ContactInquiryModel.fromEntity(ContactInquiryEntity entity) {
    return ContactInquiryModel(
      name: entity.name,
      email: entity.email,
      subject: entity.subject,
      message: entity.message,
      recipientEmail: entity.recipientEmail,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'subject': subject,
      'message': message,
      'recipientEmail': recipientEmail,
      'source': 'prasanth-portfolio',
      'submittedAt': DateTime.now().toIso8601String(),
    };
  }
}
