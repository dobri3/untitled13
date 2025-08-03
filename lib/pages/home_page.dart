import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled13/widgets/home_body_widget.dart';


// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

  class HomeBodyWidget extends StatefulWidget {
  const HomeBodyWidget({super.key});

  @override
  State<HomeBodyWidget> createState() => _HomeBodyWidgetState();
  }

  class _HomeBodyWidgetState extends State<HomeBodyWidget> {
  TextEditingController amountController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  double interest = 0.0;
  double totalResult = 0.0;
  bool _isButtonDisabled = false;

  void totalCalculate(){
  final result = (double.parse(rateController.text) /100 /12) * int.parse(monthController.text);
  final total = result * int.parse(amountController.text);
  setState(() {
  interest = total;
  totalResult = int.parse(amountController.text) + interest;
  });
  }

@override
  void initState() {
    _isButtonDisabled = false;
  }

 void _incrementCounter() {
    setState(() {
      _isButtonDisabled = true;
      // _counter++;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.notes, color: Colors.white, size: 30,),
        backgroundColor: Colors.red,
        toolbarHeight: 30,
        elevation: 0,
        actions: [
          Padding(padding: EdgeInsets.only(right: 15),
          child: GestureDetector(child: Icon(Icons.info,color: Colors.white, size: 30,), onDoubleTap: () {
    totalCalculate();
    },),
          ),
        ],
      ),
      body: Container(
        color: Colors.grey.shade300,
        child: Column(
          children: [
            Container(
              height: 170,
              decoration: const BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(100)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Align(
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Практическая работа', style: GoogleFonts.robotoMono(
                        fontSize: 32,
                        color: Colors.white,
                      ),),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
            Padding(padding: const EdgeInsets.fromLTRB(30, 10, 40, 0),
              child: Column(
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Депозит', style: GoogleFonts.robotoMono(fontSize: 20),),
                      const SizedBox(height: 5,),
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: amountController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Руб',
                          ),
                        ),
                      ),
                      const SizedBox(height: 10,),
                    ],
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('%', style: GoogleFonts.robotoMono(fontSize: 20),),
                      const SizedBox(height: 5,),
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: rateController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: '%',
                          ),
                        ),
                      ),
                      const SizedBox(height: 10,),
                    ],
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Месяцев', style: GoogleFonts.robotoMono(fontSize: 20),),
                      const SizedBox(height: 5,),
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: monthController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: '0-12',
                          ),
                        ),
                      ),
                      const SizedBox(height: 20,),
                      
                      ElevatedButton(
                        onPressed: () {
                          totalCalculate();
                         
                        },
                        child: _buildCounterButton(),
                        // Container(
                        //   height: 60,
                        //   width: double.infinity,
                        //   decoration: BoxDecoration(
                        //     color: Colors.red,
                        //     borderRadius: BorderRadius.circular(25),
                      //     ),
                      //     child: Center(
                      //       child: Text(
                      //         'Рассчитать',
                      //         style: GoogleFonts.robotoMono(fontSize: 25, color: Colors.white),
                      //       ),
                      //     ),
                      //   ),
                      ),
                      const SizedBox(height: 10,),
                      interest != null ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('result :', style: GoogleFonts.robotoMono(fontSize: 20),),
                          const SizedBox(height: 20,),
                          Center(child: Text('% : ${interest.toStringAsFixed(2)}', style: GoogleFonts.robotoMono(fontSize: 20),)),
                          const SizedBox(height: 20,),
                          Center(child: Text('Итого : ${totalResult.toStringAsFixed(2)}', style: GoogleFonts.robotoMono(fontSize: 20),)),
                          const SizedBox(height: 20,),
                        ],
                      )
                          : const SizedBox(),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
  Widget _buildCounterButton() {
    return  ElevatedButton(

      child: new Text(
          _isButtonDisabled ? "Hold on..." : "Increment"
      ),
      onPressed: () {
                          totalCalculate();
                         // _isButtonDisabled ? null : _incrementCounter;
                         
                        },
        
      
    );
  }
}



