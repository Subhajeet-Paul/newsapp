import 'package:flutter/material.dart';
import 'package:news_app/controller/fetchnews.dart';
import 'package:news_app/view/widget/newsContainer.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  @override
  void initState() {
    Fetchnews.fetchnews();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
          controller: PageController(initialPage: 0),
        scrollDirection: Axis.vertical,
          itemCount: 10,
          itemBuilder: (context , index){
        return NewsContainer(imgurl: "https://images.unsplash.com/photo-1504711434969-e33886168f5c?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D", newshead: "5G in India", newsDes: "The development of 5G technology has prompted much anticipation among the tech community and the masses. 5G has been dubbed as the next revolution in cellular technology, which will bring the people of this world even closer. The technology marks an evolutionary jump in terms of connectivity speeds, utility and business use cases of 5G. In 2021, the global services market value of 5G technology was estimated to be USD 83.24 billion. It is expected to grow at a CAGR of 23% to reach USD 188 billion by the year 2025.", newsurl: "https://www.pwc.in/consulting/technology/emerging-tech/5g-technology-a-primer.html");
      }),
    );
  }
}

