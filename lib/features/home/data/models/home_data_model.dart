import 'package:getx_clean_arch_template/features/home/domain/entities/home_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'home_data_model.g.dart';

@JsonSerializable()
class HomeDataModel {
  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'description')
  final String description;

  const HomeDataModel({required this.title, required this.description});

  factory HomeDataModel.fromJson(Map<String, dynamic> json) => _$HomeDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeDataModelToJson(this);

  // Convert to domain entity
  HomeData toEntity() {
    return HomeData(title: title, description: description);
  }

  // Create from domain entity
  factory HomeDataModel.fromEntity(HomeData entity) {
    return HomeDataModel(title: entity.title, description: entity.description);
  }
}
