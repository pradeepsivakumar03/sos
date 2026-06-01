import 'package:equatable/equatable.dart';

abstract class SOSState extends Equatable {
  const SOSState();
  
  @override
  List<Object?> get props => [];
}

class SOSInitial extends SOSState {}

class SOSLoading extends SOSState {}

class SOSActive extends SOSState {
  final String message;
  const SOSActive(this.message);
  
  @override
  List<Object?> get props => [message];
}

class SOSError extends SOSState {
  final String message;
  const SOSError(this.message);
  
  @override
  List<Object?> get props => [message];
}
