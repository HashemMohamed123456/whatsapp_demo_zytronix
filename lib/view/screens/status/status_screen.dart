import 'package:flutter/material.dart';
import 'package:whats_app_demo/view/widgets/status/status_widget.dart';
import '../../widgets/status/status_viewer_widget.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Image.asset(
            'assets/images/ico-24-meetball.png',
            width: width * 0.07,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () {},
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.03,
          vertical: height * 0.01,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Updates',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.08,
                color: Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
            SizedBox(height: height * 0.02),

            Text(
              'Status',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.05,
                color: Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
            SizedBox(height: height * 0.02),

            /// My Status row
            Row(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: width * 0.12,
                      backgroundImage: const AssetImage(
                        'assets/images/WhatsApp Image 2025-08-19 at 17.15.12_5fd3c3f7.jpg',
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: const Color(0xFF1DAB61),
                      radius: width * 0.045,
                      child: const Icon(Icons.add, color: Colors.white, size: 18),
                    )
                  ],
                ),
                SizedBox(width: width * 0.03),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Status',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.05,
                          color: Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        'Add to my status',
                        style: TextStyle(
                          fontSize: width * 0.035,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.grey[400]   // grey in dark mode
                              : Colors.grey[600],  // normal grey in light mode
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                CircleAvatar(
                  radius: width * 0.07,
                  backgroundColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[800] // grey background in dark mode
                      : Theme.of(context).cardColor, // normal in light mode
                  child: Icon(
                    Icons.camera_alt,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white // white in dark mode
                        : Colors.black, // black in light mode
                    size: width * 0.05,
                  ),
                ),
                SizedBox(width: width * 0.02),
                CircleAvatar(
                  radius: width * 0.07,
                  backgroundColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[800]
                      : Theme.of(context).cardColor,
                  child: Icon(
                    Icons.edit,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                    size: width * 0.05,
                  ),
                )
              ],
            ),

            SizedBox(height: height * 0.05),

            Text(
              'Recent Updates',
              style: TextStyle(
                fontSize: width * 0.05,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[400]   // grey in dark mode
                    : Colors.grey[600],  // normal grey in light mode
              ),
            ),
            SizedBox(height: height * 0.02),

            /// Status list
            Expanded(
              child: ListView.builder(
                itemCount: status.length,
                itemBuilder: (context, index) {
                  return StatusWidget(
                    statusModel: status[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (_, __, ___) => StatusViewer(
                            userName: status[index].name,
                            imagePath: status[index].avatarImage,
                          ),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            SizedBox(height: height * 0.02),

            Text(
              'Channels',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.05,
                color: Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
            SizedBox(height: height * 0.01),

            Text(
              'Stay updated on topics that matter to you. Find Channels to follow below',
              style: TextStyle(
                fontSize: width * 0.05,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[400]   // grey in dark mode
                    : Colors.grey[600],  // normal grey in light mode
              ),
            ),
            SizedBox(height: height * 0.015),

            Text(
              'Find Channels to follow',
              style: TextStyle(
                fontSize: width * 0.05,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[400]   // grey in dark mode
                    : Colors.grey[600],  // normal grey in light mode
              ),
            ),
            SizedBox(height: height * 0.015),

            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1DAB61),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.06,
                  vertical: height * 0.015,
                ),
                child: Text(
                  'Explore more',
                  style: TextStyle(
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
