import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Provider/fitness_provider.dart';
import '../models/fitness_model.dart';


class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({
    super.key,
    required this.userName,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final stepsController = TextEditingController();
  final caloriesController = TextEditingController();
  final workoutController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<FitnessProvider>(
        context,
        listen: false,
      ).fetchData(widget.userName);
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<FitnessProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              /// HEADER
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff4CAF50),
                      Color(0xff2E7D32),
                    ],
                  ),
                  borderRadius:
                  BorderRadius.circular(25),
                ),

                child: Row(
                  children: [

                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 35,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Welcome Back 👋",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),

                        Text(
                          widget.userName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /// TITLE
              const Text(
                "Today's Fitness",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// INPUT CARD
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color:
                      Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                    )
                  ],
                ),

                child: Column(
                  children: [

                    customField(
                      stepsController,
                      "Daily Steps",
                      Icons.directions_walk,
                    ),

                    const SizedBox(height: 18),

                    customField(
                      caloriesController,
                      "Calories Burned",
                      Icons.local_fire_department,
                    ),

                    const SizedBox(height: 18),

                    customField(
                      workoutController,
                      "Workout Minutes",
                      Icons.timer,
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.green,
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                18),
                          ),
                        ),

                        onPressed: () async {

                          final data = FitnessModel(
                            userName:
                            widget.userName,
                            steps: int.parse(
                                stepsController
                                    .text),
                            calories: int.parse(
                                caloriesController
                                    .text),
                            workoutMinutes:
                            int.parse(
                                workoutController
                                    .text),
                            date: DateTime.now()
                                .toString()
                                .substring(0, 10),
                          );

                          await provider
                              .addFitnessData(data);

                          await provider.fetchData(
                              widget.userName);

                          stepsController.clear();
                          caloriesController.clear();
                          workoutController.clear();

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                  "Fitness Saved Successfully"),
                            ),
                          );
                        },

                        child: const Text(
                          "Save Fitness",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /// DASHBOARD
              const Text(
                "Fitness Dashboard",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              GridView.count(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 1.1,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [

                  SingleChildScrollView(
                    child: dashboardCard(
                      "Steps",
                      provider.totalSteps.toString(),
                      Icons.directions_walk,
                      Colors.blue,
                    ),
                  ),
                  SingleChildScrollView(
                    child: dashboardCard(
                      "Calories",
                      provider.totalCalories
                          .toString(),
                      Icons.local_fire_department,
                      Colors.orange,
                    ),
                  ),

                  SingleChildScrollView(
                    child: dashboardCard(
                      "Workout",
                      "${provider.totalWorkout} min",
                      Icons.timer,
                      Colors.green,
                    ),
                  ),

                  SingleChildScrollView(
                    child: dashboardCard(
                      "Records",
                      provider.fitnessList.length
                          .toString(),
                      Icons.bar_chart,
                      Colors.purple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Daily Records",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              ListView.builder(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                itemCount:
                provider.fitnessList.length,

                itemBuilder: (context, index) {

                  final item =
                  provider.fitnessList[index];

                  return Container(
                    margin:
                    const EdgeInsets.only(
                        bottom: 15),

                    padding:
                    const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey
                              .withOpacity(0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [

                        Container(
                          padding:
                          const EdgeInsets.all(
                              12),

                          decoration: BoxDecoration(
                            color: Colors.green
                                .withOpacity(0.1),

                            borderRadius:
                            BorderRadius
                                .circular(15),
                          ),

                          child: const Icon(
                            Icons.fitness_center,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [

                              Text(
                                "${item.steps} Steps",
                                style:
                                const TextStyle(
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(
                                  height: 5),

                              Text(
                                "🔥 ${item.calories} Calories | ⏱ ${item.workoutMinutes} min",
                              ),
                            ],
                          ),
                        ),

                        Text(
                          item.date,
                          style: const TextStyle(
                            color: Colors.grey,
                          ),
                        )
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget customField(
      TextEditingController controller,
      String hint,
      IconData icon,
      ) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,

      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade100,

        prefixIcon: Icon(
          icon,
          color: Colors.green,
        ),

        hintText: hint,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget dashboardCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
          )
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            CircleAvatar(
              radius: 28,
              backgroundColor:
              color.withOpacity(0.1),

              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}