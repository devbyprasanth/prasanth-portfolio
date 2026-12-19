import '../../domain/entities/contact_inquiry_entity.dart';
import '../../domain/repositories/contact_repository.dart';
import '../datasources/contact_remote_datasource.dart';
import '../models/contact_inquiry_model.dart';

class ContactRepositoryImpl implements ContactRepository {
  const ContactRepositoryImpl(this._remoteDataSource);

  final ContactRemoteDataSource _remoteDataSource;

  @override
  Future<void> sendInquiry(ContactInquiryEntity inquiry) {
    return _remoteDataSource.sendInquiry(
      ContactInquiryModel.fromEntity(inquiry),
    );
  }
}
