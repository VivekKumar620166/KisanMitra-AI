import 'package:equatable/equatable.dart';

class MandiPricePoint extends Equatable {
  final DateTime day;
  final double modalPricePerQuintal;

  const MandiPricePoint({required this.day, required this.modalPricePerQuintal});

  @override
  List<Object?> get props => [day, modalPricePerQuintal];
}
