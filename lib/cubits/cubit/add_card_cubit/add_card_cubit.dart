import 'package:bloc/bloc.dart';
import 'package:first_task/models/card_model.dart';
import 'package:first_task/core/services/wallet_repository.dart';
import 'package:flutter/material.dart';

part 'add_card_state.dart';

class AddCardCubit extends Cubit<AddCardState> {
  AddCardCubit() : super(AddCardInitial());

  final WalletRepository _repository = WalletRepository.instance;
  Color color = Colors.cyan;
  int? currentIndex;

  Future<void> addNote(CardModel card) async {
    card.color = color.value;
    emit(AddCardLaoding());
    try {
      await _repository.addCardModel(card);
      emit(AddCardSuccess());
    } catch (e) {
      emit(AddCardFailure(e.toString()));
    }
  }
}
