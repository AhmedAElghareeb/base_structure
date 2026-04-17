import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/home_cubit.dart';
import '../widgets/home_body.dart';

/// Entry-point screen for the Home feature.
///
/// Provides [HomeCubit] to the widget tree and
/// triggers the initial data load via [initState].
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  /// Named route — register in your GoRouter / AppRouter.
  static const routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().loadHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is HomeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return switch (state) {
            HomeLoading() => const Center(child: CircularProgressIndicator()),
            HomeLoaded() => const HomeBody(),
            HomeError()  => Center(child: Text(state.message)),
            _                       => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
