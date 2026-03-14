import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'add_note_sheet.dart';
import 'db_helper.dart';
import 'note_card.dart';

class HomeScreen extends StatefulWidget {

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  DbHelper db = DbHelper.instance;

  List<Map<String,dynamic>> expenses = [];

  int foodTotal = 0;
  int transportTotal = 0;
  int shoppingTotal = 0;
  int otherTotal = 0;

  int totalExpense = 0;

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  void loadExpenses() async {

    expenses = await db.getExpenses();

    calculateTotals();

    setState(() {});
  }

  void calculateTotals(){

    foodTotal=0;
    transportTotal=0;
    shoppingTotal=0;
    otherTotal=0;
    totalExpense=0;

    for(var e in expenses){

      int amount = e["amount"];
      String category = e["category"];

      totalExpense += amount;

      if(category=="Food"){
        foodTotal+=amount;
      }
      else if(category=="Transport"){
        transportTotal+=amount;
      }
      else if(category=="Shopping"){
        shoppingTotal+=amount;
      }
      else{
        otherTotal+=amount;
      }
    }
  }

  void deleteExpense(int id) async{

    await db.deleteExpense(id);
    loadExpenses();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.green.shade300,
        title: Text("Expense Tracker", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(15),
          ),
        ),
      ),

      body: Column(

        children: [

          // TOTAL CARD
          Container(

            width: double.infinity,
            margin: EdgeInsets.all(15),
            padding: EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(15),
            ),

            child: Column(

              children: [

                Text(
                  "Total Expense",
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize:18
                  ),
                ),

                SizedBox(height:5),

                Text(
                  "Rs $totalExpense",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize:30,
                      fontWeight: FontWeight.bold
                  ),
                )
              ],
            ),
          ),



         // CATEGORY TOTAL
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Expanded(child: categoryBox("Food", foodTotal, Icons.fastfood)),
                SizedBox(width:8),

                Expanded(child: categoryBox("Transport", transportTotal, Icons.directions_car)),
                SizedBox(width:8),

                Expanded(child: categoryBox("Shopping", shoppingTotal, Icons.shopping_bag)),
                SizedBox(width:8),

                Expanded(child: categoryBox("Other", otherTotal, Icons.category)),

              ],
            ),
          ),
///////////////////////////////////////////////
          SizedBox(height: 15),

          Container(
            height: 120,
            padding: EdgeInsets.symmetric(horizontal: 20),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // PIE CHART (CENTERED + SMALL)
                Expanded(
                  flex: 2,
                  child: Center(
                    child: SizedBox(
                      height: 90,
                      width: 90,
                      child: PieChart(

                        PieChartData(
                          sectionsSpace: 2,
                          centerSpaceRadius: 28, // makes donut thin

                          sections: [

                            PieChartSectionData(
                              value: foodTotal == 0 ? 0.1 : foodTotal.toDouble(),
                              color: Colors.orange,
                              radius: 12,
                              title: "",
                            ),

                            PieChartSectionData(
                              value: transportTotal == 0 ? 0.1 : transportTotal.toDouble(),
                              color: Colors.blue,
                              radius: 12,
                              title: "",
                            ),

                            PieChartSectionData(
                              value: shoppingTotal == 0 ? 0.1 : shoppingTotal.toDouble(),
                              color: Colors.purple,
                              radius: 12,
                              title: "",
                            ),

                            PieChartSectionData(
                              value: otherTotal == 0 ? 0.1 : otherTotal.toDouble(),
                              color: Colors.green,
                              radius: 12,
                              title: "",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 15),

                // CATEGORY LEGEND
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      legendItem(Colors.orange, "Food"),
                      legendItem(Colors.blue, "Transport"),
                      legendItem(Colors.purple, "Shopping"),
                      legendItem(Colors.green, "Other"),

                    ],
                  ),
                )
              ],
            ),
          ),
          //////////////////////////////////////////////

          SizedBox(height:10),

          Expanded(

            child: ListView.builder(

              itemCount: expenses.length,

              itemBuilder:(context,index){

                return ExpenseCard(
                  expense: expenses[index],
                  onDelete:(){
                    deleteExpense(expenses[index]["id"]);
                  },
                );
              },
            ),
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(

        backgroundColor: Colors.green,   // button color

        child: Icon(
          Icons.add,
          color: Colors.white,           // icon color
        ),

        onPressed: () async {

          await AddExpenseSheet.open(context);

          loadExpenses();
        },
      ),
    );
  }

  Widget categoryBox(String name,int amount,IconData icon){

    return Container(

      padding: EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          )
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Icon(icon,color: Colors.green,size:22),

          SizedBox(height:5),

          Text(
            name,
            style: TextStyle(fontSize:12),
          ),

          SizedBox(height:3),

          Text(
            "Rs $amount",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize:12
            ),
          ),

        ],
      ),
    );
  }
  Widget legendItem(Color color, String text){

    return Padding(

      padding: EdgeInsets.only(bottom:8),

      child: Row(

        children: [

          Container(
            width:12,
            height:12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),

          SizedBox(width:8),

          Text(
            text,
            style: TextStyle(fontSize:13,fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }
}