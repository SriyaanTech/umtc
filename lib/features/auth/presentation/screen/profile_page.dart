import 'package:flutter/material.dart';

import '../../../../core/widgets/MySeparator.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  child: Text('1',
                      style: TextStyle(
                        fontSize: 18,
                      )),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Basic Information',
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 2,
            color: Colors.grey,
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                    child:
                    Image.asset('assests/images/user.png',width: MediaQuery.of(context).size.width*0.10),
                //     Icon(
                //   Icons.account_circle_outlined,
                //   color: Colors.grey.shade400,
                //   size: 50,
                // )
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Name',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Text(
                          'Jon DoeJon DoeJon Doe',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                    child:
                    Image.asset('assests/images/mobile.png',width: MediaQuery.of(context).size.width*0.10),

                  //     Icon(
                //   Icons.phone_in_talk_outlined,
                //       color: Colors.grey.shade400,
                //       size: 50,
                // )
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mobile',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Text(
                          '9898989898',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                    child:
                    Image.asset('assests/images/email.png',width: MediaQuery.of(context).size.width*0.10),

                  //     Icon(
                //   Icons.email_outlined,
                //       color: Colors.grey.shade400,
                //       size: 50,
                // )
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Text(
                          'test@sriyaan.com',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          const MySeparator(color: Colors.grey),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                    child:
                    Image.asset('assests/images/start_date.png',width: MediaQuery.of(context).size.width*0.10),

                  //     Icon(
                //   Icons.calendar_month_outlined,
                //       color: Colors.grey.shade400,
                //       size: 50,
                // )
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Course Start Date',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Text(
                          '21-Sep-2022',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          const MySeparator(color: Colors.grey),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                    child:
                    Image.asset('assests/images/start_date.png',width: MediaQuery.of(context).size.width*0.10),

                  //     Icon(
                //   Icons.calendar_month_outlined,
                //       color: Colors.grey.shade400,
                //       size: 50,
                // )
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Course End Date',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Text(
                          '21-Sep-2023',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          const MySeparator(color: Colors.grey),

        ],
      ),
    );
  }
}
