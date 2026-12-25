class TeacherAvailabilityResponse {
  final String? status;
  final SlotData? slots;

  TeacherAvailabilityResponse({
    this.status,
    this.slots,
  });

  factory TeacherAvailabilityResponse.fromJson(Map<String, dynamic> json) {
    return TeacherAvailabilityResponse(
      status: json["status"],
      slots: json["slots"] != null
          ? SlotData.fromJson(json["slots"])
          : null,
    );
  }
}

class SlotData {
  final List<TeacherSlot> morning;
  final List<TeacherSlot> afternoon;
  final List<TeacherSlot> evening;

  SlotData({
    required this.morning,
    required this.afternoon,
    required this.evening,
  });

  factory SlotData.fromJson(Map<String, dynamic> json) {
    return SlotData(
      morning: (json["morning"] as List? ?? [])
          .map((e) => TeacherSlot.fromJson(e))
          .toList(),
      afternoon: (json["afternoon"] as List? ?? [])
          .map((e) => TeacherSlot.fromJson(e))
          .toList(),
      evening: (json["evening"] as List? ?? [])
          .map((e) => TeacherSlot.fromJson(e))
          .toList(),
    );
  }
}

class TeacherSlot {
  final String slotId;
  final String timeLabel;
  final bool isAvailable;

  TeacherSlot({
    required this.slotId,
    required this.timeLabel,
    required this.isAvailable,
  });

  factory TeacherSlot.fromJson(Map<String, dynamic> json) {
    return TeacherSlot(
      slotId: json["slot_id"],
      timeLabel: json["time_label"],
      isAvailable: json["is_available"],
    );
  }
}