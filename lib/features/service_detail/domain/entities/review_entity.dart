import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String reviewerName;
  final String comment;
  final double rating;
  final String date;

  const ReviewEntity({
    required this.reviewerName,
    required this.comment,
    required this.rating,
    required this.date,
  });

  @override
  List<Object?> get props => [reviewerName, comment, rating, date];
}