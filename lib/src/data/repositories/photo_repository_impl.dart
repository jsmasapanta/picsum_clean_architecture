import '../../domain/entities/photo.dart';
import '../datasources/picsum_datasource.dart';

class PhotoRepositoryImpl {
  final PicsumDataSource dataSource;

  PhotoRepositoryImpl(this.dataSource);

  Future<List<Photo>> getPhotos({
    required int page,
    required int limit,
  }) {
    return dataSource.fetchPhotos(page: page, limit: limit);
  }
}
