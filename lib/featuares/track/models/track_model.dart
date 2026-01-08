class TrackModel {
  final bool? status;
  final int? code;
  final String? message;
  final Data? data;

  TrackModel({
    this.status,
    this.code,
    this.message,
    this.data,
  });

  TrackModel.fromJson(Map<String, dynamic> json)
      : status = json['status'] as bool?,
        code = json['code'] as int?,
        message = json['message'] as String?,
        data = (json['data'] as Map<String,dynamic>?) != null ? Data.fromJson(json['data'] as Map<String,dynamic>) : null;

  Map<String, dynamic> toJson() => {
    'status' : status,
    'code' : code,
    'message' : message,
    'data' : data?.toJson()
  };
}

class Data {
  final Complaint? complaint;
  final dynamic lastAdminNote;

  Data({
    this.complaint,
    this.lastAdminNote,
  });

  Data.fromJson(Map<String, dynamic> json)
      : complaint = (json['complaint'] as Map<String,dynamic>?) != null ? Complaint.fromJson(json['complaint'] as Map<String,dynamic>) : null,
        lastAdminNote = json['last_admin_note'];

  Map<String, dynamic> toJson() => {
    'complaint' : complaint?.toJson(),
    'last_admin_note' : lastAdminNote
  };
}

class Complaint {
  final String? type;
  final String? section;
  final String? status;

  Complaint({
    this.type,
    this.section,
    this.status,
  });

  Complaint.fromJson(Map<String, dynamic> json)
      : type = json['type'] as String?,
        section = json['section'] as String?,
        status = json['status'] as String?;

  Map<String, dynamic> toJson() => {
    'type' : type,
    'section' : section,
    'status' : status
  };
}