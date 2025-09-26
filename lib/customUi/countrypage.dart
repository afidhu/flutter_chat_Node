import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:get/get.dart';

class CountryPage extends StatefulWidget {
 CountryPage({super.key});

  @override
  State<CountryPage> createState() => _CountryPageState();
}

class _CountryPageState extends State<CountryPage> {
  var selectedCountry ='INDIA'.obs;
  @override
  Widget build(BuildContext context) {
    return  Column(
        children: [
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () {
                    DropDownState(
                      dropDown: DropDown(
                        bottomSheetTitle: const Text(
                          "Countries",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        data: <SelectedListItem>[
                          SelectedListItem(data: 'Tokyo',),
                          SelectedListItem(data: 'New York'),
                          SelectedListItem(data: 'London'),
                        ],
                        onSelected: (selectedItems) {
                         var selectedCountryList= selectedItems.map((item) => item.data).toList();
                          print(selectedCountryList.first);
                          List<String> list = [];
                          for (var item in selectedItems) {
                            list.add(item.data);
                            print(item.data);
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Selected: ${list.join(', ')}",
                              ),
                            ),
                          );
                          if (selectedItems.isNotEmpty) {
                            selectedCountry.value = selectedItems.first.data;
                          }
                        },
                      ),
                    ).showModal(context);
                  },
                  child: const Text("Select Country"),
                ),
                SizedBox(width: 10,),
                Obx(()=>Text(selectedCountry.value))
              ],
            ),
          ),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              ),
              hintText: 'Enter Phone'
            ),
          ),

          MaterialButton(
             color: Colors.green[400],
              onPressed: (){},
            child: Text('NEXT'),
          )
        ],
      );

  }
}
