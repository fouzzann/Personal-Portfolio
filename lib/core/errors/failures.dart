import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final List<Object?> properties;

  const Failure([this.properties = const <Object?>[]]);

  @override
  List<Object?> get props => [properties];
}

// General failures
class ServerFailure extends Failure {
  final String? message;
  const ServerFailure({this.message}) : super();
}

class CacheFailure extends Failure {
  const CacheFailure() : super();
}
