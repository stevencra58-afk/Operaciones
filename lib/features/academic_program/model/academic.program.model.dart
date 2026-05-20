// To parse this JSON data, do
//
//     final academicProgramResponse = academicProgramResponseFromJson(jsonString);

import 'dart:convert';

AcademicProgramResponse academicProgramResponseFromJson(String str) => AcademicProgramResponse.fromJson(json.decode(str));

String academicProgramResponseToJson(AcademicProgramResponse data) => json.encode(data.toJson());

class AcademicProgramResponse {
    List<AcademicProgram> academicPrograms;

    AcademicProgramResponse({
        required this.academicPrograms,
    });

    factory AcademicProgramResponse.fromJson(Map<String, dynamic> json) => AcademicProgramResponse(
        academicPrograms: List<AcademicProgram>.from(json["academic_programs"].map((x) => AcademicProgram.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "academic_programs": List<dynamic>.from(academicPrograms.map((x) => x.toJson())),
    };
}

class AcademicProgram {
    int id;
    String name;

    AcademicProgram({
        required this.id,
        required this.name,
    });

    factory AcademicProgram.fromJson(Map<String, dynamic> json) => AcademicProgram(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}
