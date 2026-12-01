import 'package:flutter/material.dart';

import 'accounts.dart';
import 'stay.dart';
import 'theme.dart';

void main() => runApp(const RimbaHouse());

class RimbaHouse extends StatelessWidget {
  const RimbaHouse({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Rimba House',
        debugShowCheckedModeBanner: false,
        theme: houseTheme,
        home: const HotelFlow(),
      );
}

enum HotelPage { signup, login, dashboard, rooms }

class HotelFlow extends StatefulWidget {
  const HotelFlow({super.key});

  @override
  State<HotelFlow> createState() => _HotelFlowState();
}

class _HotelFlowState extends State<HotelFlow> {
  HotelPage _page = HotelPage.signup;
  String _guest = 'Guest';
  late DateTime _checkIn =
      DateUtils.dateOnly(DateTime.now()).add(const Duration(days: 1));
  late DateTime _checkOut = _checkIn.add(const Duration(days: 2));

  void _open(HotelPage page) {
    FocusScope.of(context).unfocus();
    setState(() => _page = page);
  }

  Future<void> _pickDate({required bool arrival}) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final last = today.add(const Duration(days: 365));
    final first = arrival ? today : _checkIn.add(const Duration(days: 1));
    final current = arrival ? _checkIn : _checkOut;
    final selected = await showDatePicker(
      context: context,
      helpText: arrival ? 'Select check-in' : 'Select check-out',
      initialDate: current.isBefore(first) ? first : current,
      firstDate: first,
      lastDate: arrival ? last.subtract(const Duration(days: 1)) : last,
    );
    if (selected == null || !mounted) return;
    setState(() {
      if (arrival) {
        _checkIn = selected;
        if (!_checkOut.isAfter(_checkIn)) {
          _checkOut = _checkIn.add(const Duration(days: 1));
        }
      } else {
        _checkOut = selected;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_page == HotelPage.signup || _page == HotelPage.login) {
      final signup = _page == HotelPage.signup;
      return AccountScreen(
        key: ValueKey(_page),
        signup: signup,
        onSwitch: () => _open(signup ? HotelPage.login : HotelPage.signup),
        onContinue: (name) {
          _guest = name;
          _open(HotelPage.dashboard);
        },
      );
    }

    final dates =
        '${dateLabel(context, _checkIn)} to ${dateLabel(context, _checkOut)}';
    return Scaffold(
      appBar: AppBar(
        title: const BrandMark(),
        actions: [
          IconButton(
            tooltip: 'Return to login',
            onPressed: () => _open(HotelPage.login),
            icon: const Icon(Icons.logout_rounded),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: IndexedStack(
        index: _page == HotelPage.dashboard ? 0 : 1,
        sizing: StackFit.expand,
        children: [
          Dashboard(
            guest: _guest,
            checkIn: _checkIn,
            checkOut: _checkOut,
            onSelectDate: (arrival) => _pickDate(arrival: arrival),
            onRooms: () => _open(HotelPage.rooms),
          ),
          RoomList(dates: dates),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _page == HotelPage.dashboard ? 0 : 1,
        onDestinationSelected: (index) =>
            _open(index == 0 ? HotelPage.dashboard : HotelPage.rooms),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.landscape_outlined),
              selectedIcon: Icon(Icons.landscape),
              label: 'Hotel'),
          NavigationDestination(
              icon: Icon(Icons.bed_outlined),
              selectedIcon: Icon(Icons.bed),
              label: 'Rooms'),
        ],
      ),
    );
  }
}
