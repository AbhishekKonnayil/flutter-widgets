import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

enum SingingCharacter { Abhishek, Abhijith }

class CupertinoRadioExample extends StatefulWidget {
  const CupertinoRadioExample({super.key});

  @override
  State<CupertinoRadioExample> createState() => _CupertinoRadioExampleState();
}

class _CupertinoRadioExampleState extends State<CupertinoRadioExample> {
  SingingCharacter? _character = SingingCharacter.Abhijith;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cupertino Radio Example'),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CupertinoListTile(
              title: const Text('Abhijith'),
              leading: CupertinoRadio<SingingCharacter>(
                value: SingingCharacter.Abhijith,
                groupValue: _character,
                onChanged: (SingingCharacter? value) {
                  setState(() {
                    _character = value;
                  });
                },
              ),
            ),
            CupertinoListTile(
              backgroundColorActivated: Colors.blueGrey,
              title: const Text('Abhishek'),
              leading: CupertinoRadio<SingingCharacter>(
                value: SingingCharacter.Abhishek,
                groupValue: _character,
                onChanged: (SingingCharacter? value) {
                  setState(() {
                    _character = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Selected: ${_character.toString().split('.').last}',
              style: const TextStyle(fontSize: 18.0),
            ),
          ],
        ),
      ),
    );
  }
}
