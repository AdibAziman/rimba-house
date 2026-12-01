# Rimba House

Rimba House is a Flutter hotel booking prototype for TMA3084 Lab 6. It shows a fictional hotel in Kuching, Sarawak.

## Run locally

Use Flutter 3.27.3 or newer and Chrome.

```sh
flutter pub get
flutter run -d chrome
```

For Android, connect a device or start an Android emulator, then choose it from `flutter devices`.

## App flow

The Signup and Login forms validate sample input and open the dashboard. They do not create an account or store passwords. The dashboard lets a guest choose stay dates. The room list filters sample rooms by maximum nightly price, facilities and room type. Open a room's expansion panel to see its full description and facilities. All data is local for this UI lab.

## Photo credits

The hotel and room photos are illustrative images from [Unsplash](https://unsplash.com/license).

- [Resort pool by Antonio Araujo](https://unsplash.com/photos/luxury-resort-with-infinity-pool-and-lounge-chairs-on-hillside-AFd25jow7mw)
- [Deluxe room by Meklay YOTKHAMSAY](https://unsplash.com/photos/a-neatly-made-bed-in-a-modern-hotel-room-mNdhu5gl_P4)
- [Suite interior by Rakib Khan](https://unsplash.com/photos/hotel-room-with-sofa-and-chairs-aFtZj8nDPho)
- [Family room by Tran Vinh](https://unsplash.com/photos/modern-hotel-room-with-two-beds-and-large-windows-pe1xVjJJlE4)
