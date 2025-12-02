import '../entities/photo.dart';
import '../../data/repositories/photo_repository_impl.dart';

class GetPhotosUsecase {
  final PhotoRepositoryImpl repository;

  GetPhotosUsecase(this.repository);

  Future<List<Photo>> call({
    required int page,
    required int limit,
  }) {
    return repository.getPhotos(page: page, limit: limit);
  }
}
