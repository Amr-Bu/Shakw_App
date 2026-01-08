class ComplaintDetailsModel {
  final bool? status;
  final Data? data;

  ComplaintDetailsModel({
    this.status,
    this.data,
  });

  ComplaintDetailsModel.fromJson(Map<String, dynamic> json)
      : status = json['status'] as bool?,
        data = (json['data'] as Map<String,dynamic>?) != null ? Data.fromJson(json['data'] as Map<String,dynamic>) : null;

  Map<String, dynamic> toJson() => {
    'status' : status,
    'data' : data?.toJson()
  };
}

class Data {
  final int? id;
  final int? citizenId;
  final String? type;
  final String? section;
  final String? location;
  final String? nationalId;
  final String? description;
  final String? serialNumber;
  final String? status;
  final String? createdAt;
  final List<Attachments>? attachments;
  final List<EmployeeNotes>? employeeNotes;
  final String? lastEmployeeNote;

  Data({
    this.id,
    this.citizenId,
    this.type,
    this.section,
    this.location,
    this.nationalId,
    this.description,
    this.serialNumber,
    this.status,
    this.createdAt,
    this.attachments,
    this.employeeNotes,
    this.lastEmployeeNote,
  });

  Data.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int?,
        citizenId = json['citizen_id'] as int?,
        type = json['type'] as String?,
        section = json['section'] as String?,
        location = json['location'] as String?,
        nationalId = json['national_id'] as String?,
        description = json['description'] as String?,
        serialNumber = json['serial_number'] as String?,
        status = json['status'] as String?,
        createdAt = json['created_at'] as String?,
        attachments = (json['attachments'] as List?)?.map((dynamic e) => Attachments.fromJson(e as Map<String,dynamic>)).toList(),
        employeeNotes = (json['employee_notes'] as List?)?.map((dynamic e) => EmployeeNotes.fromJson(e as Map<String,dynamic>)).toList(),
        lastEmployeeNote = json['last_employee_note'] as String?;

  Map<String, dynamic> toJson() => {
    'id' : id,
    'citizen_id' : citizenId,
    'type' : type,
    'section' : section,
    'location' : location,
    'national_id' : nationalId,
    'description' : description,
    'serial_number' : serialNumber,
    'status' : status,
    'created_at' : createdAt,
    'attachments' : attachments?.map((e) => e.toJson()).toList(),
    'employee_notes' : employeeNotes?.map((e) => e.toJson()).toList(),
    'last_employee_note' : lastEmployeeNote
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

class EmployeeNotes {
  final String? status;
  final String? notes;
  final String? employee;
  final String? createdAt;

  EmployeeNotes({
    this.status,
    this.notes,
    this.employee,
    this.createdAt,
  });

  EmployeeNotes.fromJson(Map<String, dynamic> json)
      : status = json['status'] as String?,
        notes = json['notes'] as String?,
        employee = json['employee'] as String?,
        createdAt = json['created_at'] as String?;

  Map<String, dynamic> toJson() => {
    'status' : status,
    'notes' : notes,
    'employee' : employee,
    'created_at' : createdAt
  };
}