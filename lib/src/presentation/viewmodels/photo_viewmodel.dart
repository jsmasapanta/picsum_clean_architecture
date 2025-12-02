import 'package:flutter/material.dart';

import '../../domain/entities/photo.dart';
import '../../domain/usecases/get_photos_usecase.dart';

class PhotoViewModel extends ChangeNotifier {
  final GetPhotosUsecase getPhotosUsecase;

  PhotoViewModel(this.getPhotosUsecase);

  List<Photo> _photos = [];
  String _searchText = '';
  bool _loading = false;
  String? _error;
  int _currentPage = 1;
  int _pageSize = 20;

  List<Photo> get photos {
    if (_searchText.isEmpty) return _photos;
    final query = _searchText.toLowerCase();
    return _photos
        .where((p) =>
    p.author.toLowerCase().contains(query) ||
        p.id.toLowerCase().contains(query))
        .toList();
  }

  bool get loading => _loading;
  String? get error => _error;
  int get currentPage => _currentPage;
  int get pageSize => _pageSize;

  Future<void> loadPhotos() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await getPhotosUsecase(
        page: _currentPage,
        limit: _pageSize,
      );
      _photos = result;
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void updateSearch(String value) {
    _searchText = value;
    notifyListeners();
  }

  void changePageSize(int newSize) {
    _pageSize = newSize;
    _currentPage = 1;
    loadPhotos();
  }

  void nextPage() {
    _currentPage++;
    loadPhotos();
  }

  void previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      loadPhotos();
    }
  }
}
