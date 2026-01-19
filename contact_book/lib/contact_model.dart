class ContactModel {
final int id;
final String name;
final String phone_number;
final String alternate_number;
final String email;
final String notes;
final String created_date;

  ContactModel({required this.id, required this.name, required this.phone_number, required this.alternate_number, required this.email, required this.notes, required this.created_date});

factory ContactModel.fromjson(Map<String,dynamic> json){
print("data type:${json['NOTES'].runtimeType}");
return ContactModel(
        id: json['ID'],
        name: json['NAME'],
        phone_number: json['PHONE_NUMBER'].toString(),
        alternate_number: json['ALTERNATE_NUMBER'].toString(),
        email:json['EMAIL'] ,
        notes: json['NOTES'] ,
        created_date: json['CREATED_DATE'] 
  );
}

}