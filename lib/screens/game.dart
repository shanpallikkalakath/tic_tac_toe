
import 'package:flutter/material.dart';

class Gamepage extends  StatefulWidget{
  @override
  State<Gamepage> createState() => _GamepageState();
}

class _GamepageState extends State<Gamepage> {
  static const String playerx="X";
  static const String playery="O";
  late String currentPlayer;
  late List<String> occupied;
  late bool gameEnd;

  @override
  void initState() {
    initializeGame();
    super.initState();
  }
  void initializeGame()
  {
    currentPlayer=playerx;
    gameEnd=false;
    occupied=["","","","","","","","",""]; //9empty placs
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Column(
          mainAxisAlignment:MainAxisAlignment.center,
          children: [
            _headerText(currentPlayer),
            _gameContainer(context),
            _restartButton(),


          ],
        ),
      ),
    );//scaffold
  }
  Widget _headerText(currentPlayer)
{
  return Column(
    children: [
      const Text("TIC TAC TOE",style:TextStyle(color: Colors.purple,
      fontSize: 35,
      fontWeight: FontWeight.bold
      ),),
      Text("$currentPlayer Turn"
      ,style:const TextStyle(color: Color.fromARGB(255, 0, 0, 0),
      fontSize: 35,
      fontWeight: FontWeight.bold
      ),
      )
    ],
  );
// ignore: dead_code

}
Widget  _gameContainer(context)
{
  return Container(
    height: MediaQuery.of(context).size.height/2,
    width:  MediaQuery.of(context).size.height/2,
    margin: const EdgeInsets.all(8),
    child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
    itemCount: 9
    ,itemBuilder: (BuildContext context ,int index){
      return box(index);
    }
    ),
  );
}
Widget box(int index)
{
  return InkWell(
          onTap:() {
            if(gameEnd || occupied[index].isNotEmpty){
              return ;
            }

              setState(() {

                occupied[index]=currentPlayer;
                changeturn();
                checkforwinner();
                checkforDraw();
              });
          },
          child:Container(

          color:occupied[index].isEmpty?Colors.black26:
          occupied[index]==playerx?Colors.blue:
          Colors.pink
          ,
          margin: const EdgeInsets.all(8),
          child: Center(
            child: Text(occupied[index],
            style: const TextStyle(fontSize: 50),
            
            ),
          ),
        
      ),
    
  );
}
 _restartButton()
 {
  return ElevatedButton(onPressed: (){
    setState(() {
      initializeGame();
    });
  }
  , child: const Text("RESTART BUTTON"));
 }

changeturn()
{
  if(currentPlayer==playerx){
      currentPlayer=playery;
  }
    
  else{
    currentPlayer=playerx;
  }

}
checkforwinner()
{
List<List<int>> winninglist=[
  [0,1,2],
  [3,4,5],
  [6,7,8],
  [0,4,8],
  [2,4,6],
  [0,3,6],
  [1,4,7],
  [2,5,8],
];
for (var winningpos in winninglist){
    String playerposition0=occupied[winningpos[0]];
    String playerposition1=occupied[winningpos[1]];
    String playerposition2=occupied[winningpos[2]];

    if(playerposition0.isNotEmpty){
      if(playerposition0==playerposition1 && playerposition0==playerposition2){
        showgameovermessage("PLAYER $playerposition0 WON");
        gameEnd=true;
        return;
      }
    }
}
}
checkforDraw(){
  if(gameEnd)
  {
    return;
  }
  bool draw =true;
  for(var occupiedPlayer in occupied)
  {
    if(occupiedPlayer.isEmpty)
    {
      draw =false;
    }
  }
  if(draw)
  {
    showgameovermessage("DRAW");
    gameEnd=true;
  }
}
showgameovermessage(String message)
{
  ScaffoldMessenger.of(context).showSnackBar
  (SnackBar(backgroundColor:Colors.blueGrey,
   content: Text("GAME OVER \n $message",
   textAlign: TextAlign.center,
   style: const TextStyle(fontSize:20),)));
}
}

