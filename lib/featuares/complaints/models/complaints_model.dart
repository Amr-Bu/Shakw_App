class ComplaintsModel {
  final bool? status;
  final List<Complaints>? complaints;

  ComplaintsModel({
    this.status,
    this.complaints,
  });

  ComplaintsModel.fromJson(Map<String, dynamic> json)
      : status = json['status'] as bool?,
        complaints = (json['complaints'] as List?)?.map((dynamic e) => Complaints.fromJson(e as Map<String,dynamic>)).toList();

  Map<String, dynamic> toJson() => {
    'status' : status,
    'complaints' : complaints?.map((e) => e.toJson()).toList()
  };
}

class Complaints {
  final int? id;
  final Complaint? complaint;
  final String? lastEmployeeNote;
  final String? employeeStatus;
  final String? updatedAt;

  Complaints({
    this.id,
    this.complaint,
    this.lastEmployeeNote,
    this.employeeStatus,
    this.updatedAt,
  });

  Complaints.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int?,
        complaint = (json['complaint'] as Map<String,dynamic>?) != null ? Complaint.fromJson(json['complaint'] as Map<String,dynamic>) : null,
        lastEmployeeNote = json['last_employee_note'] as String?,
        employeeStatus = json['employee_status'] as String?,
        updatedAt = json['updated_at'] as String?;

  Map<String, dynamic> toJson() => {
    'id' : id,
    'complaint' : complaint?.toJson(),
    'last_employee_note' : lastEmployeeNote,
    'employee_status' : employeeStatus,
    'updated_at' : updatedAt
  };
}

class Complaint {
  final String? type;
  final String? section;
  final String? serialNumber;
  final String? location;
  final String? description;
  final String? status;
  final String? createdAt;
  final List<Attachments>? attachments;

  Complaint({
    this.type,
    this.section,
    this.serialNumber,
    this.location,
    this.description,
    this.status,
    this.createdAt,
    this.attachments,
  });

  Complaint.fromJson(Map<String, dynamic> json)
      : type = json['type'] as String?,
        section = json['section'] as String?,
        serialNumber = json['serial_number'] as String?,
        location = json['location'] as String?,
        description = json['description'] as String?,
        status = json['status'] as String?,
        createdAt = json['created_at'] as String?,
        attachments = (json['attachments'] as List?)?.map((dynamic e) => Attachments.fromJson(e as Map<String,dynamic>)).toList();

  Map<String, dynamic> toJson() => {
    'type' : type,
    'section' : section,
    'serial_number' : serialNumber,
    'location' : location,
    'description' : description,
    'status' : status,
    'created_at' : createdAt,
    'attachments' : attachments?.map((e) => e.toJson()).toList()
  };
}

class Attachments {
  final String? fileName;
  final String? url;
  final int? size;
  final String? mimeType;

  Attachments({
    this.fileName,
    this.url,
    this.size,
    this.mimeType,
  });

  Attachments.fromJson(Map<String, dynamic> json)
      : fileName = json['file_name'] as String?,
        url = json['url'] as String?,
        size = json['size'] as int?,
        mimeType = json['mime_type'] as String?;

  Map<String, dynamic> toJson() => {
    'file_name' : fileName,
    'url' : url,
    'size' : size,
    'mime_type' : mimeType
  };
}