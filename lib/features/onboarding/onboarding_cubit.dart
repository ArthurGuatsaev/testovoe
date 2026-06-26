import 'package:bloc/bloc.dart';

import '../../services/onboarding/onboarding_service.dart';
import 'onboarding_state.dart';

final class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._onboardingService) : super(const OnboardingState());

  final OnboardingService _onboardingService;

  Future<void> continueOnboarding() async {
    if (state.isSaving) {
      return;
    }

    emit(const OnboardingState(status: OnboardingStatus.saving));

    await _onboardingService.markOnboardingSeen();

    if (isClosed) {
      return;
    }

    emit(const OnboardingState(status: OnboardingStatus.completed));
  }
}
