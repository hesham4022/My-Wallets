import 'package:first_task/models/wallet_model.dart';
import 'package:first_task/core/services/wallet_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'addwallet_state.dart';

class AddwalletCubit extends Cubit<AddwalletState> {
  AddwalletCubit() : super(AddWalletInitial());

  final WalletRepository _repository = WalletRepository.instance;

  Future<void> addWallet(WalletModel wallet) async {
    emit(AddWalletLaoding());
    try {
      await _repository.addWalletModel(wallet);
      emit(AddWalletSuccess());
    } catch (e) {
      emit(AddWalletFailure(e.toString()));
    }
  }
}
