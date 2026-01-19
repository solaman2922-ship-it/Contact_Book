import 'package:contact_book/contact_model.dart';
import 'package:contact_book/contact_repositry.dart';
import 'package:flutter/material.dart';

class ViewContactDetails extends StatefulWidget {
  const ViewContactDetails({super.key});

  @override
  State<ViewContactDetails> createState() => _ViewContactDetailsState();
}

class _ViewContactDetailsState extends State<ViewContactDetails> {

List<ContactModel> displayData = [];

void getData()async{
ContactRepositry contact = ContactRepositry();
final result = await contact.getContactBookDetail();
setState(() {
  displayData = result;
});
}

@override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List View"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: displayData.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${displayData[index].id}'),
                  Text('${displayData[index].name}'),
                  Text('${displayData[index].phone_number}'),
                  Text('${displayData[index].alternate_number}'),
                  Text('${displayData[index].email}'),
                  Text('${displayData[index].notes}'),
                  Text('${displayData[index].created_date}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              "$title :",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
