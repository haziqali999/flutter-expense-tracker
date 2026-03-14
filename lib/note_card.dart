import 'package:flutter/material.dart';

class ExpenseCard extends StatefulWidget {

  final Map<String, dynamic> expense;
  final VoidCallback onDelete;

  const ExpenseCard({
    super.key,
    required this.expense,
    required this.onDelete,
  });

  @override
  State<ExpenseCard> createState() => _ExpenseCardState();
}

class _ExpenseCardState extends State<ExpenseCard>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> opacity;
  late Animation<Offset> slide;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );

    opacity = Tween<double>(begin: 0, end: 1).animate(controller);

    slide = Tween<Offset>(
      begin: Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeOut,
    ));

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  IconData getIcon(){

    String category = widget.expense["category"];

    if(category == "Food"){
      return Icons.fastfood;
    }
    else if(category == "Transport"){
      return Icons.directions_car;
    }
    else if(category == "Shopping"){
      return Icons.shopping_bag;
    }
    else{
      return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {

    return FadeTransition(

      opacity: opacity,

      child: SlideTransition(

        position: slide,

        child: Card(

          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          child: ListTile(

            leading: CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: Icon(getIcon(), color: Colors.green),
            ),

            title: Text(widget.expense["title"]),

            subtitle: Text(widget.expense["category"]),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [

                Text(
                  "Rs ${widget.expense["amount"]}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),

                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: widget.onDelete,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}