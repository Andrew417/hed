class WishlistState {}

class InitialWishlistState extends WishlistState {}

class ErrorWishlistState extends WishlistState {
  final String message;
  ErrorWishlistState({required this.message});
}

class LoadingWishlistState extends WishlistState {}

class SuccessWishlistState extends WishlistState {}
