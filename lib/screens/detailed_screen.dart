import 'package:flutter/material.dart';
import 'package:space/core/colors/app_colors.dart';
import 'package:space/core/images/app_images.dart';
import '../models/planet_model.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class DetailsScreen extends StatelessWidget {
  final PlanetModel planet;

  const DetailsScreen({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(144),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(AppImages.topImage, fit: BoxFit.cover),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black,
                    Colors.transparent,
                    AppColors.black,
                  ],
                ),
              ),
            ),
            Center(
              child:Text(
                planet.planetName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ) ,
            ),
            Positioned(
              left: 16,
              top: 16,
              child: CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.red,
                child: IconButton(
                  onPressed: () { Navigator.of(context).pop();},
                  icon: const Icon(Icons.arrow_back, color: AppColors.white),
                ),
              ),
            ),
            Positioned(
              left: 16,
              bottom: 16,
              child: Text(
                planet.title,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 343,
              width: double.infinity,
              child:ModelViewer(
                src: planet.model3D,
                alt: planet.planetName,
                autoRotate: false,
                autoPlay: false,
                cameraControls: true,
                exposure: 1.5,
                shadowIntensity: 1,
                debugLogging: true,
              )
            ),

            const SizedBox(height: 20),

            const Text(
              "About",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              planet.about,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 20),

            detailItem("Distance from Sun (km)", planet.distanceFromSun),

            detailItem("Length of Day (hours)", planet.lengthOfDay),

            detailItem("Orbital Period (Earth years)", planet.orbitalPeriod),

            detailItem("Radius (km)", planet.radius),

            detailItem("Mass (kg)", planet.mass),

            detailItem("Gravity (m/s²)", planet.gravity),

            detailItem("Surface Area (km²)", planet.surfaceArea),
          ],
        ),
      ),
    );
  }

  Widget detailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title : ",
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(color: AppColors.white, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
