import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/fd_service.dart';
import '../models/fd_model.dart';
import '../widgets/fd_details_card.dart';
import '../screens/add_fd.dart';


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FDService fdService = FDService();
  final AuthService authService = AuthService();

  List<FDModel> fds = [];
  int selectedIndex = 0;

  void loadFDs() async {
    var data = await fdService.getFDs(authService.currentUser!.uid);
    setState(() {
      fds = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadFDs();
  }

  @override
  Widget build(BuildContext context) {
    FDModel? selectedFD = fds.isNotEmpty ? fds[selectedIndex] : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Fixed Deposits"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                  context, MaterialPageRoute(builder: (_) => AddFDScreen()));
              loadFDs();
            },
          ),
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                authService.signOut();
                Navigator.pop(context);
              })
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 6,
            child: selectedFD == null
                ? const Center(child: Text("No FD Added"))
                : FDDetailsCard(fd: selectedFD),
          ),
          Expanded(
            flex: 4,
            child: CupertinoPicker(
              itemExtent: 40,
              onSelectedItemChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              children: fds
                  .map((fd) => Center(child: Text(fd.name)))
                  .toList(),
            ),
          )
        ],
      ),
    );
  }
}