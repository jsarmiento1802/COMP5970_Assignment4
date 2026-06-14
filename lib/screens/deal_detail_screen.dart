import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/deal.dart';

class DealDetailScreen extends StatelessWidget {
  final Deal deal;

  const DealDetailScreen({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Deal Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  deal.thumb,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 120,
                    width: 200,
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: const Icon(Icons.videogame_asset, size: 48),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              deal.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.store, size: 18, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Text(deal.storeName, style: theme.textTheme.bodyLarge),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.calendar_today,
                    size: 18, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Text('Released: ${deal.releaseDate}',
                    style: theme.textTheme.bodyLarge),
              ],
            ),
            const SizedBox(height: 24),
            _buildPriceSection(theme),
            const SizedBox(height: 24),
            _buildRatingsSection(theme),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _openDeal(),
                icon: const Icon(Icons.open_in_new),
                label: const Text('View Deal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pricing',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Regular Price'),
                Text(deal.formattedNormalPrice,
                    style: const TextStyle(
                        decoration: TextDecoration.lineThrough)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Sale Price'),
                Text(
                  deal.formattedSalePrice,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: deal.isFree ? Colors.green : theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            if (deal.savingsPercent > 0) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('You Save'),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      deal.formattedSavings,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRatingsSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ratings',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(),
            _buildRatingRow(
              'Metacritic',
              deal.metacriticScoreValue > 0
                  ? '${deal.metacriticScore}/100'
                  : 'N/A',
              _metacriticColor(deal.metacriticScoreValue),
            ),
            const SizedBox(height: 8),
            _buildRatingRow(
              'Steam Rating',
              deal.steamRatingPercentValue > 0
                  ? '${deal.steamRatingPercent}% ${deal.steamRatingText}'
                  : 'N/A',
              _steamColor(deal.steamRatingPercentValue),
            ),
            const SizedBox(height: 8),
            _buildRatingRow(
              'Deal Rating',
              '${deal.dealRatingValue.toStringAsFixed(1)}/10',
              theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(value,
            style: TextStyle(fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Color _metacriticColor(int score) {
    if (score >= 75) return Colors.green;
    if (score >= 50) return Colors.orange;
    if (score > 0) return Colors.red;
    return Colors.grey;
  }

  Color _steamColor(int percent) {
    if (percent >= 70) return Colors.green;
    if (percent >= 40) return Colors.orange;
    if (percent > 0) return Colors.red;
    return Colors.grey;
  }

  Future<void> _openDeal() async {
    final url = Uri.parse(
        'https://www.cheapshark.com/redirect?dealID=${deal.dealID}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
