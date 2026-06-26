import 'package:bloc/bloc.dart';

import 'home_state.dart';

final class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required bool hasActiveSubscription})
    : super(HomeState(hasActiveSubscription: hasActiveSubscription));
}
