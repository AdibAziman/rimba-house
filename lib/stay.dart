import 'package:flutter/material.dart';

import 'theme.dart';

String dateLabel(BuildContext context, DateTime date) =>
    MaterialLocalizations.of(context).formatMediumDate(date);

class Dashboard extends StatelessWidget {
  const Dashboard({
    super.key,
    required this.guest,
    required this.checkIn,
    required this.checkOut,
    required this.onSelectDate,
    required this.onRooms,
  });

  final String guest;
  final DateTime checkIn;
  final DateTime checkOut;
  final ValueChanged<bool> onSelectDate;
  final VoidCallback onRooms;

  @override
  Widget build(BuildContext context) => PageScroll(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Heading('Hello, $guest', size: 25),
            const SizedBox(height: 13),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 238,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset('assets/retreat.jpg', fit: BoxFit.cover),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Color(0xD7182923)],
                          stops: [.25, 1],
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 19,
                      right: 19,
                      bottom: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Rimba House',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 34,
                                  height: 1.12,
                                  fontWeight: FontWeight.w800)),
                          SizedBox(height: 6),
                          Row(children: [
                            Icon(Icons.location_on_outlined,
                                color: Colors.white, size: 18),
                            SizedBox(width: 5),
                            Flexible(
                                child: Text('Kuching, Sarawak',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600))),
                          ]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
                'A hillside retreat with an outdoor pool and rooms overlooking the gardens.',
                style: TextStyle(color: muted, height: 1.45)),
            const SizedBox(height: 18),
            Surface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Heading('Plan your stay', size: 22),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      Expanded(
                          child: _DateButton(
                              label: 'Check-in',
                              date: checkIn,
                              onPressed: () => onSelectDate(true))),
                      const SizedBox(width: 10),
                      Expanded(
                          child: _DateButton(
                              label: 'Check-out',
                              date: checkOut,
                              onPressed: () => onSelectDate(false))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                      onPressed: onRooms,
                      icon: const Icon(Icons.bed_outlined),
                      label: const Text('Explore rooms')),
                ],
              ),
            ),
            const SizedBox(height: 17),
            const Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                _FacilityChip(Facility.pool),
                _FacilityChip(Facility.breakfast),
                _FacilityChip(Facility.wifi),
              ],
            ),
          ],
        ),
      );
}

class _DateButton extends StatelessWidget {
  const _DateButton(
      {required this.label, required this.date, required this.onPressed});

  final String label;
  final DateTime date;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          side: const BorderSide(color: line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.calendar_today_outlined, size: 15),
              const SizedBox(width: 5),
              Flexible(
                  child: Text(label,
                      style: const TextStyle(color: muted, fontSize: 12))),
            ]),
            const SizedBox(height: 5),
            Text(dateLabel(context, date),
                style: const TextStyle(
                    color: ink, fontWeight: FontWeight.w700, fontSize: 13)),
          ],
        ),
      );
}

enum Facility {
  wifi('Wi-Fi', Icons.wifi),
  breakfast('Breakfast', Icons.free_breakfast_outlined),
  parking('Parking', Icons.local_parking),
  pool('Pool', Icons.pool_outlined);

  const Facility(this.label, this.icon);
  final String label;
  final IconData icon;
}

enum RoomType {
  all('All'),
  deluxe('Deluxe'),
  suite('Suite'),
  family('Family');

  const RoomType(this.label);
  final String label;
}

class HotelRoom {
  const HotelRoom(this.name, this.type, this.price, this.image, this.summary,
      this.details, this.facilities);

  final String name;
  final RoomType type;
  final int price;
  final String image;
  final String summary;
  final String details;
  final Set<Facility> facilities;
}

const rooms = [
  HotelRoom(
      'Canopy Deluxe',
      RoomType.deluxe,
      260,
      'canopy',
      'King bed · 2 guests · Garden view',
      'A quiet room with a king bed, rain shower and reading chair by the window.',
      {Facility.wifi, Facility.parking}),
  HotelRoom(
      'Riverstone Suite',
      RoomType.suite,
      430,
      'river',
      'King bed · 2 guests · Separate lounge',
      'A roomy suite with a separate lounge, a work desk and access to the pool.',
      {Facility.wifi, Facility.breakfast, Facility.parking, Facility.pool}),
  HotelRoom(
      'Rimba Family Room',
      RoomType.family,
      540,
      'rimba',
      'Two beds · 4 guests · Pool access',
      'A family room with space for four guests, breakfast and access to the outdoor pool.',
      {Facility.wifi, Facility.breakfast, Facility.parking, Facility.pool}),
];

class RoomList extends StatefulWidget {
  const RoomList({super.key, required this.dates});

  final String dates;

  @override
  State<RoomList> createState() => _RoomListState();
}

class _RoomListState extends State<RoomList> {
  double _budget = 650;
  RoomType _type = RoomType.all;
  final Set<Facility> _facilities = {};
  final Set<String> _expanded = {};

  void _reset() => setState(() {
        _budget = 650;
        _type = RoomType.all;
        _facilities.clear();
      });

  @override
  Widget build(BuildContext context) {
    final shown = rooms
        .where((room) =>
            room.price <= _budget &&
            (_type == RoomType.all || room.type == _type) &&
            room.facilities.containsAll(_facilities))
        .toList();

    return PageScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Heading('Rooms'),
          const SizedBox(height: 5),
          Text(widget.dates, style: const TextStyle(color: muted)),
          const SizedBox(height: 12),
          Surface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Heading('Filters', size: 19),
                    TextButton(onPressed: _reset, child: const Text('Reset')),
                  ],
                ),
                Text('Maximum RM ${_budget.round()} per night',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                Slider(
                  min: 200,
                  max: 650,
                  divisions: 18,
                  value: _budget,
                  label: 'RM ${_budget.round()}',
                  onChanged: (value) => setState(() => _budget = value),
                ),
                const Text('Room type',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                Wrap(
                  spacing: 4,
                  children: [
                    for (final type in RoomType.values)
                      InkWell(
                        onTap: () => setState(() => _type = type),
                        borderRadius: BorderRadius.circular(8),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Radio<RoomType>(
                            value: type,
                            groupValue: _type,
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onChanged: (value) =>
                                setState(() => _type = value ?? RoomType.all),
                          ),
                          Text(type.label),
                        ]),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text('Facilities',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final facility in Facility.values)
                      InkWell(
                        onTap: () => _toggleFacility(
                            facility, !_facilities.contains(facility)),
                        borderRadius: BorderRadius.circular(8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: _facilities.contains(facility),
                              onChanged: (checked) =>
                                  _toggleFacility(facility, checked ?? false),
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                            Text(facility.label),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Heading('${shown.length} ${shown.length == 1 ? 'room' : 'rooms'}',
              size: 21),
          const SizedBox(height: 9),
          if (shown.isEmpty)
            const Surface(
                child: Text(
                    'No rooms match these filters. Try a higher budget or fewer facilities.')),
          for (final room in shown) _roomCard(room),
        ],
      ),
    );
  }

  void _toggleFacility(Facility facility, bool checked) {
    setState(() {
      if (checked) {
        _facilities.add(facility);
      } else {
        _facilities.remove(facility);
      }
    });
  }

  Widget _roomCard(HotelRoom room) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset('assets/${room.image}.jpg',
                  height: 150, fit: BoxFit.cover, semanticLabel: room.name),
              ExpansionPanelList(
                elevation: 0,
                expandedHeaderPadding: EdgeInsets.zero,
                expansionCallback: (_, isExpanded) => setState(() {
                  if (isExpanded) {
                    _expanded.add(room.name);
                  } else {
                    _expanded.remove(room.name);
                  }
                }),
                children: [
                  ExpansionPanel(
                    canTapOnHeader: true,
                    backgroundColor: Colors.white,
                    isExpanded: _expanded.contains(room.name),
                    headerBuilder: (_, __) => ListTile(
                      title: Text(room.name,
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle:
                          Text('${room.summary}\nRM ${room.price} / night'),
                    ),
                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(room.details,
                                style: const TextStyle(
                                    height: 1.45, color: muted)),
                            const SizedBox(height: 9),
                            Wrap(spacing: 7, runSpacing: 7, children: [
                              for (final facility in room.facilities)
                                _FacilityChip(facility)
                            ]),
                          ]),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

class _FacilityChip extends StatelessWidget {
  const _FacilityChip(this.facility);
  final Facility facility;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration:
            BoxDecoration(color: sage, borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 9),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(facility.icon, size: 15, color: forest),
            const SizedBox(width: 5),
            Text(facility.label,
                style: const TextStyle(
                    color: forest, fontSize: 12, fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

class Surface extends StatelessWidget {
  const Surface({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      );
}
