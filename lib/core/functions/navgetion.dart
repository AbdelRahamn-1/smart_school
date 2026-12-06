import 'package:flutter/material.dart';

extension Navgetions on BuildContext {
  void PushTo (Widget screen){
    Navigator.push(this, MaterialPageRoute(builder: (_) => screen));
  }

  void PushReblacementTo (Widget screen){
    Navigator.pushReplacement(this, MaterialPageRoute(builder: (_) => screen));
  }
}

