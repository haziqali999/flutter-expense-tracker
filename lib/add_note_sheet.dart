import 'package:flutter/material.dart';
import 'db_helper.dart';

class AddExpenseSheet {

  static Future open(BuildContext context){

    TextEditingController title = TextEditingController();
    TextEditingController amount = TextEditingController();

    String category = "Food";

    DbHelper db = DbHelper.instance;

    // CATEGORY IMAGES
    String foodImg = "assets/images/food.jpg";
    String transportImg = "assets/images/traveling.jpg";
    String shoppingImg = "assets/images/shopping.jpg";
    String otherImg = "assets/images/other.jpg";

    return showModalBottomSheet(

      context: context,
      isScrollControlled: true,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      clipBehavior: Clip.antiAlias,

      builder:(context){

        return StatefulBuilder(

          builder:(context,setState){

            String getCategoryImage(){

              if(category=="Food"){
                return foodImg;
              }
              else if(category=="Transport"){
                return transportImg;
              }
              else if(category=="Shopping"){
                return shoppingImg;
              }
              else{
                return otherImg;
              }
            }

            Widget catItem(String name,IconData icon){

              bool selected = category==name;

              return GestureDetector(

                onTap:(){
                  setState(() {
                    category=name;
                  });
                },

                child: Column(

                  children: [

                    CircleAvatar(
                      radius:28,

                      backgroundColor:
                      selected
                          ? Colors.green
                          : Colors.green.shade100,

                      child: Icon(
                        icon,
                        color:selected
                            ? Colors.white
                            : Colors.green,
                      ),
                    ),

                    SizedBox(height:5),

                    Text(
                      name,
                      style: TextStyle(color: Colors.white),
                    )
                  ],
                ),
              );
            }

            return Container(

              decoration: BoxDecoration(

                image: DecorationImage(

                  image: AssetImage(getCategoryImage()),

                  fit: BoxFit.cover,

                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.45),
                    BlendMode.darken,
                  ),
                ),
              ),

              child: Padding(

                padding: EdgeInsets.only(
                  left:20,
                  right:20,
                  top:20,
                  bottom:MediaQuery.of(context).viewInsets.bottom + 20,
                ),

                child: SingleChildScrollView(

                  child: Column(

                    mainAxisSize: MainAxisSize.min,

                    children: [

                      Text(
                        "Add Expense",
                        style: TextStyle(
                          fontSize:22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height:20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [

                          catItem("Food",Icons.fastfood),
                          catItem("Transport",Icons.directions_car),
                          catItem("Shopping",Icons.shopping_bag),
                          catItem("Other",Icons.category),

                        ],
                      ),

                      SizedBox(height:20),

                      TextField(
                        controller:title,
                        style: TextStyle(color: Colors.white),

                        decoration:InputDecoration(

                          labelText:"Title",
                          labelStyle: TextStyle(color: Colors.white),

                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white70),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.green),
                          ),
                        ),
                      ),

                      SizedBox(height:15),

                      TextField(
                        controller:amount,
                        keyboardType: TextInputType.number,
                        style: TextStyle(color: Colors.white),

                        decoration:InputDecoration(

                          labelText:"Amount",
                          labelStyle: TextStyle(color: Colors.white),

                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white70),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.green),
                          ),
                        ),
                      ),

                      SizedBox(height:20),

                      ElevatedButton(

                        style:ElevatedButton.styleFrom(
                          backgroundColor:Colors.green,
                          minimumSize:Size(double.infinity,50),
                        ),

                        onPressed:() async{

                          if(title.text.isEmpty || amount.text.isEmpty){
                            return;
                          }

                          await db.addExpense(
                            title.text,
                            int.parse(amount.text),
                            category,
                          );

                          Navigator.pop(context);
                        },

                        child:Text("Add Expense"),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}