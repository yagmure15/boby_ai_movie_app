// data_result.dart

sealed class DataResult<T, E> {
  const DataResult();

  /// pick metodu artık T (veri) ve E (hata) tiplerini kullanıyor
  void pick({required void Function(T data) onData, required void Function(E error) onError}) {
    if (this is DataSuccess<T, E>) {
      onData((this as DataSuccess<T, E>).data);
    } else if (this is DataFailure<T, E>) {
      onError((this as DataFailure<T, E>).error);
    }
  }
}

// Başarılı Durum
class DataSuccess<T, E> extends DataResult<T, E> {
  const DataSuccess(this.data);
  final T data;
}

// Hatalı Durum (Error artık E tipinde, Exception olmak zorunda değil)
class DataFailure<T, E> extends DataResult<T, E> {
  const DataFailure(this.error);
  final E error;
}
