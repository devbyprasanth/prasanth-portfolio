import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/contact_inquiry_model.dart';

/// Remote data source responsible for posting contact payloads to n8n.
abstract interface class ContactRemoteDataSource {
  Future<void> sendInquiry(ContactInquiryModel model);
}

class ContactRemoteDataSourceImpl implements ContactRemoteDataSource {
  const ContactRemoteDataSourceImpl();

  @override
  Future<void> sendInquiry(ContactInquiryModel model) async {
    await ApiService.post(
      ApiEndpoints.n8nContactWebhookUrl,
      payload: model.toJson(),
    );
  }
}
