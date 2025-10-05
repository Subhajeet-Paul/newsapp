import 'package:flutter/material.dart';

class NewsContainer extends StatelessWidget {

  String imgurl;
  String newshead;
  String newsDes;
  String newsurl;

  NewsContainer({super.key,
    required this.imgurl,
    required this.newshead,
    required this.newsDes,
    required this.newsurl,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(imgurl),
          Center(child: Text(newshead , style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),)),
          SizedBox(height: 10,),
          Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(newsDes ,style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30.0),
                child: ElevatedButton(
                  onPressed: (){
                  print("going to $newsurl");
                }, child: Text("Read more",style: TextStyle(fontWeight: FontWeight.bold,fontSize:20),),),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
