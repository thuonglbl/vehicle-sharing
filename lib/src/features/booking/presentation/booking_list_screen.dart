import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/providers.dart';

final myBookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final repo = ref.watch(vehicleRepositoryProvider);
  // Return all bookings relevant to user (mock: renter + owner mixed for demo simplicity, or separate tabs)
  // detailed query should come from repo. Let's ask mock repo to return BOTH for the demo user
  // Assuming logged in as 'user1' (renter) or 'owner1' (owner).
  // For demo, we might want to see both sides.
  // Actually, let's just fetch Renter bookings for now.
  return repo.getBookingsForUser('user1');
});

class BookingListScreen extends ConsumerWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingAsync = ref.watch(myBookingsProvider);

    return bookingAsync.when(
      data: (bookings) {
        if (bookings.isEmpty) return const Center(child: Text('No bookings yet'));
        return ListView.builder(
          itemCount: bookings.length,
          itemBuilder: (context, index) {
            final booking = bookings[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                title: Text('Booking #${booking.id.substring(0, 4)}'),
                subtitle: Text('Status: ${booking.status.label}'),
                trailing: Chip(label: Text(booking.status.label)),
                onTap: () {
                    // Navigate to details/action
                    // context.push('/booking/${booking.id}');
                },
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }
}
