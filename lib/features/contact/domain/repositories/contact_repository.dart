import '../entities/contact_inquiry_entity.dart';

/// Contract for submitting contact inquiries to an external backend/webhook.
abstract interface class ContactRepository {
  Future<void> sendInquiry(ContactInquiryEntity inquiry);
}
