import 'package:getx_clean_arch_template/core/errors/failures.dart';
import 'package:getx_clean_arch_template/features/home/domain/entities/home_data.dart';
import 'package:getx_clean_arch_template/features/home/domain/usecases/usecase.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final HomeUseCase homeUseCase;

  HomeController({required this.homeUseCase});

  // State management
  final RxBool isLoading = true.obs;
  final Rx<HomeData?> homeData = Rx<HomeData?>(null);
  final Rx<String?> errorMessage = Rx<String?>(null);

  // UI state
  final count = 0.obs;
  final selectedItem = 'Option 1'.obs;
  final sliderValue = 50.0.obs;
  final isChecked = false.obs;
  final isSwitched = false.obs;
  final radioValue = 'Option A'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    isLoading.value = true;
    errorMessage.value = null;

    final result = await homeUseCase.execute();

    result.when(
      success: (data) {
        homeData.value = data;
        isLoading.value = false;
      },
      failure: (failure) {
        errorMessage.value = _mapFailureToMessage(failure);
        isLoading.value = false;
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is NetworkFailure) {
      return 'Network error: ${failure.message}';
    } else if (failure is ServerFailure) {
      return 'Server error: ${failure.message}';
    } else if (failure is CacheFailure) {
      return 'Cache error: ${failure.message}';
    } else if (failure is NotFoundFailure) {
      return 'Data not found: ${failure.message}';
    } else {
      return 'Unknown error: ${failure.message}';
    }
  }

  void increment() {
    count.value++;
  }

  void decrement() {
    count.value--;
  }

  void reset() {
    count.value = 0;
  }

  void retry() {
    fetchHomeData();
  }
}
