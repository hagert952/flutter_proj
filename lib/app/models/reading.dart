class Reading{
  final int systolic;
  final int diastolic;
  final int pulse;
  final DateTime timestamp;

Reading({
required this.systolic,required this.diastolic,required this.pulse,DateTime?timestamp}):timestamp=timestamp??DateTime.now()

;
Map<String,dynamic>toJson()=>{
"systolic":systolic,
"diastolic":diastolic,
"pulse":pulse,"timestamp":timestamp.toIso8601String()
};
factory Reading.fromJson(Map<String,dynamic>json)=>
Reading(systolic: json['systolic']
, diastolic:json["diastolic"], pulse: json['pulse']

,timestamp: DateTime.parse(json['timestamp'] as String)
);

}