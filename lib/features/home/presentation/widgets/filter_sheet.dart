import 'package:flutter/material.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  RangeValues _priceRange = const RangeValues(100, 500);
  String _selectedSort = 'popularity';
  final Set<String> _selectedCategories = {'Vêtements', 'Chaussures'};

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, controller) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Filtrer', style: Theme.of(context).textTheme.headlineSmall),
              Expanded(
                child: ListView(
                  controller: controller,
                  children: [
                    const SizedBox(height: 24),
                    Text(
                      'Fourchette de prix',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    RangeSlider(
                      values: _priceRange,
                      min: 0,
                      max: 800,
                      divisions: 80,
                      labels: RangeLabels(
                        '€${_priceRange.start.toInt()}',
                        '€${_priceRange.end.toInt()}',
                      ),
                      onChanged: (values) =>
                          setState(() => _priceRange = values),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Catégories',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _allCategories
                          .map(
                            (category) => ChoiceChip(
                              label: Text(category),
                              selected: _selectedCategories.contains(category),
                              onSelected: (selected) {
                                setState(() {
                                  if (selected) {
                                    _selectedCategories.add(category);
                                  } else {
                                    _selectedCategories.remove(category);
                                  }
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Trier par',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: _sortOptions
                          .map(
                            (option) => RadioListTile<String>(
                              title: Text(option.label),
                              subtitle: Text(option.subtitle),
                              value: option.value,
                              groupValue: _selectedSort,
                              onChanged: (value) => setState(
                                () => _selectedSort = value ?? option.value,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Réinitialiser'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Afficher 68 articles'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SortOption {
  const _SortOption({
    required this.value,
    required this.label,
    required this.subtitle,
  });

  final String value;
  final String label;
  final String subtitle;
}

const _sortOptions = [
  _SortOption(value: 'popularity', label: 'Popularité', subtitle: 'Recommandé'),
  _SortOption(value: 'new', label: 'Nouveautés', subtitle: 'Dernières sorties'),
  _SortOption(
    value: 'price_low',
    label: 'Prix croissant',
    subtitle: 'Du moins cher au plus cher',
  ),
  _SortOption(
    value: 'price_high',
    label: 'Prix décroissant',
    subtitle: 'Du plus cher au moins cher',
  ),
];

const _allCategories = [
  'Vêtements',
  'Chaussures',
  'Sacs',
  'Accessoires',
  'Électronique',
  'Bijoux',
];
