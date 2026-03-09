import 'package:demoproject/providers/employeeprovider.dart';
import 'package:demoproject/screens/add.dart';
import 'package:demoproject/screens/detaipage.dart';
import 'package:demoproject/screens/update.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    final provider = Provider.of<Employeeprovider>(context,listen:false);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await provider.getData();
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<Employeeprovider>(
       
        builder: (BuildContext context, Employeeprovider val, Widget? child) {
         return Padding(
           padding: const EdgeInsets.all(20.0),
           child: Column(
            children: [
             TextFormField(
                   decoration: InputDecoration(
                              hintText: "Search",
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                      
                            ),
                ),
                SizedBox(height: 20,),
                 Expanded(
                       child: ListView.separated(itemCount: val.employees.length,
                                     itemBuilder: (context, index) {
                                      final taskdata =val.employees[index] ;
                                      return InkWell(
                                        onTap: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(employee: taskdata),));
                                        },
                                        child: Container(
                                         decoration: BoxDecoration(color: const Color.fromARGB(255, 145, 195, 162),borderRadius: BorderRadius.circular(15)),
                                         child: Row(
                                                            children: [
                                                              Column(
                                                                children: [
                                                                  Text(taskdata.name),
                                                                  Text(taskdata.department)
                                                                ],
                                                              ),
                                                              Spacer(),
                                                              Column(
                                                                children: [
                                                                  IconButton(onPressed: () =>  showDialog(context: context, 
                                                      builder: (context) => AlertDialog(
                                                           title: Text("Delete"),
                                                           content: Text("Are you sure you want to delete?"),
                                                           actions: [
                                                    TextButton(onPressed: () {
                                                      Navigator.pop(context);
                                                    }, child: Text("cancel")),
                                                    TextButton(onPressed: () {
                                                      val.deletedata(taskdata.id!);
                                                      Navigator.pop(context);
                                                    }, child: Text("Delete"))
                                                           ],
                                                      ),), icon: Icon(Icons.delete)),
                                                         IconButton(onPressed: () {
                                                             Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateScreen(employee: taskdata),));
                                                               }, icon: Icon(Icons.update))
                                                                   ],
                                                                     )
                                                            ],
                                                                         
                                         ),
                                        ),
                                      );
                                     }, separatorBuilder: (BuildContext context, int index) { return Divider(height: 15,); },),
                     ),
                     FloatingActionButton(onPressed: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => AddDataScreen(),));
                  },
                  child: Icon(Icons.add),)
                
             
                           
            ],
                   ),
         );
          },
        
      ),
    );
  }
}