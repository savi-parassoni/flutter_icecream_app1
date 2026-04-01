import 'dart:convert';
import 'dart:ffi';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/icecream/icecream_detail_view.dart';

import 'model/icecream.dart';

class IcecreamView extends StatelessWidget {
  const IcecreamView({super.key});

  Future<IcecreamData> loadIcecreams() async {
    final rawIcecream = await rootBundle.loadString('assets/icecreams.json');
    final icecreams = IcecreamData.fromRawJson(rawIcecream);
    return icecreams;
  }

  @override
  Widget build(BuildContext context) {
    IceCreams? selectedIcecream;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Icecream',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text(
            'We have something yummy for you',
            style: Theme.of(context).textTheme.bodySmall!,
          ),
          SizedBox(height: 20),
          Expanded(
            child: FutureBuilder<IcecreamData>(
              future: loadIcecreams(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done &&
                    snapshot.data!.icecreams!.isNotEmpty) {
                  final icecream = snapshot.data!.icecreams;
                  selectedIcecream = icecream![0];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height / 3,
                        width: MediaQuery.sizeOf(context).width,
                        child: ListView.builder(
                          itemBuilder: (context, index) {
                            final icecreams = icecream[index];
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        IcecreamDetailView(icecream: icecreams),
                                  ),
                                );
                              },
                              child: IceCreamCard(icecreams: icecreams),
                            );
                          },
                          itemCount: icecream.length!,
                          scrollDirection: Axis.horizontal,
                        ),
                      ),
                    ],
                  );
                } else {
                  return Center(child: CircularProgressIndicator.adaptive());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class IceCreamCard extends StatelessWidget {
  const IceCreamCard({super.key, required this.icecreams});

  final IceCreams icecreams;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Card(
        clipBehavior: Clip.hardEdge,
        color: Colors.orange.shade100,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: icecreams.image,
              child: CachedNetworkImage(
                imageUrl: icecreams.image,
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.2),
                colorBlendMode: BlendMode.darken,
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      icecreams.flavour,
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(color: Colors.black),
                    ),
                    Text(
                      icecreams.price,
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
