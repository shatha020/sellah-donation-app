import 'package:flutter/material.dart';

class  ProgressBarWidget extends StatelessWidget {
  final double? widthFactor;
  final int? numberOfItems;
  final AlignmentGeometry? alignment;

  const ProgressBarWidget({
    super.key, this.widthFactor, 
    this.numberOfItems,
    this.alignment
    
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(  color: Colors.grey[200],),
      child: FractionallySizedBox(
        alignment: alignment ?? Alignment.center,
        widthFactor:widthFactor ?? 0.20,
        child: Container(
          decoration: BoxDecoration(  color: Theme.of(context).primaryColor ),
          child:  Center(child: Text( "${numberOfItems ?? 0}%", style: const TextStyle( color: Colors.white,   fontSize: 12, fontWeight: FontWeight.bold, ), ),
          ),
        ),
      ),
    );
  }
}
