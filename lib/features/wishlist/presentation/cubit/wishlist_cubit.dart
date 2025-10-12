import 'package:bookia/features/home/data/models/book_product_response/product.dart';
import 'package:bookia/features/wishlist/data/repo/wishlist_repo.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(InitialWishlistState());

  List<Product> books = [];

  void getWishlist() {
    emit(LoadingWishlistState());

    WishlistRepo.getWishlist().then((value) {
      if (value == null) {
        emit(ErrorWishlistState(message: 'this is an error'));
      } else {
        books = value.data?.data ?? [];
        emit(SuccessWishlistState());
      }
    });
  }
}
