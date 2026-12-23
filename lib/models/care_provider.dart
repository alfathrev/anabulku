class CareProviderData {
  const CareProviderData({
    required this.name,
    required this.distance,
    required this.rating,
    required this.hours,
    required this.address,
    required this.services,
    required this.appointment,
  });

  final String name;
  final String distance;
  final String rating;
  final String hours;
  final String address;
  final String services;
  final String appointment;

  static const providers = <CareProviderData>[
    CareProviderData(
      name: 'PawCare Vet & Petshop',
      distance: '1.2 km',
      rating: '4.8',
      hours: 'Open · 08:00–21:00',
      address: '18 Willow Lane, Maple District',
      services: 'Vet consultation · Skin & coat check · General examination · Vaccinations',
      appointment: 'Wed, 4 Nov 2026 · 10:00',
    ),
    CareProviderData(
      name: 'Whisker Veterinary Clinic',
      distance: '2.0 km',
      rating: '4.7',
      hours: 'Open · 09:00–20:00',
      address: '24 Willow Lane, Maple District',
      services:
          'Vet consultation · General examination · Vaccinations · Dental care',
      appointment: 'Thu, 5 Nov 2026 · 11:30',
    ),
    CareProviderData(
      name: 'NightPaws Emergency Vet',
      distance: '2.8 km',
      rating: '4.9',
      hours: 'Open 24 hours · Emergency vet',
      address: '7 Oak Avenue, Maple District',
      services: 'Emergency care · Vet consultation · Surgery · Critical care',
      appointment: 'Available 24 hours',
    ),
  ];
}
