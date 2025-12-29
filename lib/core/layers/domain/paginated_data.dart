import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_data.freezed.dart';

@Freezed(genericArgumentFactories: true)
abstract class PaginatedData<T> with _$PaginatedData<T> {
  const factory PaginatedData({@Default([]) List<T> items, @Default(1) int currentPage, @Default(1) int totalPages}) =
      _PaginatedData<T>;
  const PaginatedData._();

  bool get hasMore => currentPage < totalPages;
  bool get isEmpty => items.isEmpty;
  bool get isNotEmpty => items.isNotEmpty;
}
