class NotificationModel {
  NotificationModel({
    required this.status,
    required this.data,
  });

  final bool? status;
  final List<Datum> data;

  NotificationModel copyWith({
    bool? status,
    List<Datum>? data,
  }) {
    return NotificationModel(
      status: status ?? this.status,
      data: data ?? this.data,
    );
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json){
    return NotificationModel(
      status: json["status"],
      data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );
  }

}

class Datum {
  Datum({
    required this.data,
    required this.createdAt,
  });

  final Data? data;
  final String? createdAt;

  Datum copyWith({
    Data? data,
    String? createdAt,
  }) {
    return Datum(
      data: data ?? this.data,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Datum.fromJson(Map<String, dynamic> json){
    return Datum(
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      createdAt: json["created_at"],
    );
  }

}

class Data {
  Data({
    required this.complaintId,
    required this.serialNumber,
    required this.status,
    required this.message,
  });

  final int? complaintId;
  final String? serialNumber;
  final String? status;
  final String? message;

  Data copyWith({
    int? complaintId,
    String? serialNumber,
    String? status,
    String? message,
  }) {
    return Data(
      complaintId: complaintId ?? this.complaintId,
      serialNumber: serialNumber ?? this.serialNumber,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      complaintId: json["complaint_id"],
      serialNumber: json["serial_number"],
      status: json["status"],
      message: json["message"],
    );
  }

}
