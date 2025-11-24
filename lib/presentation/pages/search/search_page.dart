import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching ? _buildSearchField() : const Text('Search'),
        actions: [
          IconButton(
            icon: _isSearching ? const Icon(Icons.close) : const Icon(Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Vineyards'),
            Tab(text: 'Producers'),
            Tab(text: 'Wines'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVineyardsTab(),
          _buildProducersTab(),
          _buildWinesTab(),
        ],
      ),
    );
  }
  
  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: const InputDecoration(
        hintText: 'Search...',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.white60),
      ),
      style: const TextStyle(color: Colors.white),
      onChanged: (query) => _updateSearchQuery(query),
    );
  }
  
  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _updateSearchQuery('');
      }
    });
  }
  
  void _updateSearchQuery(String query) {
    setState(() {
      _searchQuery = query;
    });
  }
  
  Widget _buildVineyardsTab() {
    if (_searchQuery.isEmpty) {
      return _buildRecentSearches('vineyards');
    }
    
    // This would be replaced with actual search results from a repository
    return _buildSearchResults(
      'vineyards',
      [
        'Romanée-Conti',
        'La Tâche',
        'Montrachet',
        'Clos de Vougeot',
        'Les Amoureuses',
      ].where((name) => name.toLowerCase().contains(_searchQuery.toLowerCase())).toList(),
    );
  }
  
  Widget _buildProducersTab() {
    if (_searchQuery.isEmpty) {
      return _buildRecentSearches('producers');
    }
    
    // This would be replaced with actual search results from a repository
    return _buildSearchResults(
      'producers',
      [
        'Domaine de la Romanée-Conti',
        'Domaine Leroy',
        'Domaine Armand Rousseau',
        'Domaine Leflaive',
        'Domaine Comte Georges de Vogüé',
      ].where((name) => name.toLowerCase().contains(_searchQuery.toLowerCase())).toList(),
    );
  }
  
  Widget _buildWinesTab() {
    if (_searchQuery.isEmpty) {
      return _buildRecentSearches('wines');
    }
    
    // This would be replaced with actual search results from a repository
    return _buildSearchResults(
      'wines',
      [
        'Romanée-Conti Grand Cru',
        'La Tâche Grand Cru',
        'Montrachet Grand Cru',
        'Chambertin Grand Cru',
        'Musigny Grand Cru',
      ].where((name) => name.toLowerCase().contains(_searchQuery.toLowerCase())).toList(),
    );
  }
  
  Widget _buildRecentSearches(String type) {
    // This would be replaced with actual recent searches from local storage
    final List<String> recentSearches = [
      'Romanée-Conti',
      'Domaine Leroy',
      'Chambertin',
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Recent Searches',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Expanded(
          child: recentSearches.isEmpty
              ? _buildEmptyState('No recent searches')
              : ListView.builder(
                  itemCount: recentSearches.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.history),
                      title: Text(recentSearches[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          // Remove from recent searches
                        },
                      ),
                      onTap: () {
                        _searchController.text = recentSearches[index];
                        _updateSearchQuery(recentSearches[index]);
                      },
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Popular $type',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Expanded(
          child: _buildPopularItems(type),
        ),
      ],
    );
  }
  
  Widget _buildPopularItems(String type) {
    List<Map<String, dynamic>> items = [];
    
    switch (type) {
      case 'vineyards':
        items = [
          {'name': 'Romanée-Conti', 'subtitle': 'Grand Cru, Vosne-Romanée'},
          {'name': 'La Tâche', 'subtitle': 'Grand Cru, Vosne-Romanée'},
          {'name': 'Montrachet', 'subtitle': 'Grand Cru, Puligny-Montrachet'},
        ];
        break;
      case 'producers':
        items = [
          {'name': 'Domaine de la Romanée-Conti', 'subtitle': 'Vosne-Romanée'},
          {'name': 'Domaine Leroy', 'subtitle': 'Vosne-Romanée'},
          {'name': 'Domaine Armand Rousseau', 'subtitle': 'Gevrey-Chambertin'},
        ];
        break;
      case 'wines':
        items = [
          {'name': 'Romanée-Conti Grand Cru', 'subtitle': 'DRC, Vosne-Romanée'},
          {'name': 'La Tâche Grand Cru', 'subtitle': 'DRC, Vosne-Romanée'},
          {'name': 'Montrachet Grand Cru', 'subtitle': 'Various producers'},
        ];
        break;
    }
    
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.trending_up),
          title: Text(items[index]['name']),
          subtitle: Text(items[index]['subtitle']),
          onTap: () {
            _searchController.text = items[index]['name'];
            _updateSearchQuery(items[index]['name']);
          },
        );
      },
    );
  }
  
  Widget _buildSearchResults(String type, List<String> results) {
    if (results.isEmpty) {
      return _buildEmptyState('No $type found matching "$_searchQuery"');
    }
    
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(results[index]),
          onTap: () {
            // Navigate to details page
          },
        );
      },
    );
  }
  
  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
} 