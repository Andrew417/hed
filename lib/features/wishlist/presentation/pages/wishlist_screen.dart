import 'dart:developer';

import 'package:bookia/core/services/local/local_helper.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:bookia/features/wishlist/presentation/widgets/wishlist_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log(LocalHelper.getUserData()?.token ?? '');
    return BlocProvider(
      create: (context) => WishlistCubit()..getWishlist(),
      child: Scaffold(
        appBar: AppBar(title: Text('Wishlist'), centerTitle: true),
        body: wishlistBuilder(),
      ),
    );
  }

  Padding wishlistBuilder() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          var cubit = context.read<WishlistCubit>();
          if (state is! SuccessWishlistState) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.separated(
            itemCount: cubit.books.length,
            itemBuilder: (context, index) {
              return WishlistCard(product: cubit.books[index]);
            },
            separatorBuilder: (context, index) => const Divider(height: 10),
          );
        },
      ),
    );
  }
}
