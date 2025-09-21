import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';

class CustomDropDwonList extends StatefulWidget {
  final String title;
  final TextEditingController dropdwonName;
  final TextEditingController dropdwonId;
  final List<SelectedListItem> selecdata;
  final void Function(String id)? onCange;
  const CustomDropDwonList({
    super.key,
    required this.title,
    required this.dropdwonName,
    required this.dropdwonId,
    required this.selecdata,
    this.onCange,
  });

  @override
  State<CustomDropDwonList> createState() => _CustomDropDwonListState();
}

class _CustomDropDwonListState extends State<CustomDropDwonList> {
  void dropDwonListSearch() {
    DropDownState(
      DropDown(
        isDismissible: true,
        bottomSheetTitle: Text(
          widget.title,
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            fontSize: 20.0,
          ),
        ),
        data: widget.selecdata ?? [],
        onSelected: (selectedItems) {
          SelectedListItem selectedListItem = selectedItems[0];
          widget.dropdwonName.text = selectedListItem.name;
          widget.dropdwonId.text = selectedListItem.value.toString();

          if (widget.onCange != null) {
            widget.onCange!(selectedListItem.value.toString());
          }
        },
        // enableMultipleSelection: true,
        // maxSelectedItems: 3,
      ),
    ).showModal(context);
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: true,
      controller: widget.dropdwonName,
      cursorColor: Colors.black,
      onTap: () {
        FocusScope.of(context).unfocus();
        dropDwonListSearch();
      },
      decoration: InputDecoration(
          hintText: widget.dropdwonName.text.isEmpty
              ? widget.title
              : widget.dropdwonName.text,
          hintStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
          label: Container(
              margin: const EdgeInsets.symmetric(horizontal: 9),
              child: Text("Category")),
          suffixIcon: InkWell(child: Icon(Icons.arrow_drop_down)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30))),
    );
  }
}
