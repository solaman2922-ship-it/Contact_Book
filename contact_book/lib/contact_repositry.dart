import 'dart:convert';
import 'dart:developer';
import 'package:contact_book/contact_model.dart';
import 'package:http/http.dart' as http;

class ContactRepositry {

Future <List<ContactModel>> getContactBookDetail() async{

String url="http://192.168.1.13:3000/api/get/contact_book";
try {
  final result= await http.get(Uri.parse(url));
  log("${result.statusCode}");
  if(result.statusCode==200 || result.statusCode==201){
    List body = jsonDecode(result.body);

    List<ContactModel> datas = body.map((item){
     return  ContactModel.fromjson(item);
    }).toList();

    return datas;
  }
  else{
   throw Exception("Someting went wrong at getcontactbookdetails");
  }
} catch (e) {

  print(e);
   throw Exception("Someting went wrong at getcontactbookdetails");

}

}

postdetail(object)async{
String url="http://192.168.1.13:3000/api/get/contact_book";
try {
  final result =await http.post(Uri.parse(url),body: object,headers: {"Content-Type": "application/json"});

} catch (e) {
  
}
}

}