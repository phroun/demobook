import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../services/database_service.dart';
import '../widgets/contact_card.dart';
import 'contact_form_screen.dart';
import 'contact_detail_screen.dart';

enum SortOption {
  name,
  friendRating,
  enemyRating,
  hotnessRating,
  dtfOnly,
}

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final DatabaseService _databaseService = DatabaseService();
  List<Contact> _contacts = [];
  List<Contact> _filteredContacts = [];
  bool _isLoading = true;
  String _searchQuery = '';
  SortOption _currentSort = SortOption.name;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadContacts() async {
    setState(() => _isLoading = true);
    try {
      final contacts = await _databaseService.getAllContacts();
      setState(() {
        _contacts = contacts;
        _applyFiltersAndSort();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading contacts: $e')),
        );
      }
    }
  }

  void _applyFiltersAndSort() {
    List<Contact> result = List.from(_contacts);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result.where((contact) {
        return contact.fullName.toLowerCase().contains(query) ||
            (contact.email?.toLowerCase().contains(query) ?? false) ||
            (contact.phone?.contains(query) ?? false);
      }).toList();
    }

    // Apply sort
    switch (_currentSort) {
      case SortOption.name:
        result.sort((a, b) => a.fullName.compareTo(b.fullName));
        break;
      case SortOption.friendRating:
        result.sort((a, b) => b.friendRating.compareTo(a.friendRating));
        break;
      case SortOption.enemyRating:
        result.sort((a, b) => b.enemyRating.compareTo(a.enemyRating));
        break;
      case SortOption.hotnessRating:
        result.sort((a, b) => b.hotnessRating.compareTo(a.hotnessRating));
        break;
      case SortOption.dtfOnly:
        result = result.where((c) => c.isDTF).toList();
        result.sort((a, b) => b.hotnessRating.compareTo(a.hotnessRating));
        break;
    }

    _filteredContacts = result;
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _applyFiltersAndSort();
    });
  }

  void _onSortChanged(SortOption option) {
    setState(() {
      _currentSort = option;
      _applyFiltersAndSort();
    });
    Navigator.pop(context);
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Sort & Filter',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('By Name'),
              trailing: _currentSort == SortOption.name
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () => _onSortChanged(SortOption.name),
            ),
            ListTile(
              leading: const Icon(Icons.people, color: Colors.green),
              title: const Text('By Friend Rating'),
              trailing: _currentSort == SortOption.friendRating
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () => _onSortChanged(SortOption.friendRating),
            ),
            ListTile(
              leading: const Icon(Icons.warning, color: Colors.red),
              title: const Text('By Enemy Rating'),
              trailing: _currentSort == SortOption.enemyRating
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () => _onSortChanged(SortOption.enemyRating),
            ),
            ListTile(
              leading: const Icon(Icons.local_fire_department, color: Colors.orange),
              title: const Text('By Hotness'),
              trailing: _currentSort == SortOption.hotnessRating
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () => _onSortChanged(SortOption.hotnessRating),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.pink),
              title: const Text('DTF Only'),
              trailing: _currentSort == SortOption.dtfOnly
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () => _onSortChanged(SortOption.dtfOnly),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteContact(Contact contact) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Contact'),
        content: Text('Are you sure you want to delete ${contact.fullName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && contact.id != null) {
      await _databaseService.deleteContact(contact.id!);
      _loadContacts();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${contact.fullName} deleted')),
        );
      }
    }
  }

  Future<void> _navigateToForm({Contact? contact}) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => ContactFormScreen(contact: contact),
      ),
    );

    if (result == true) {
      _loadContacts();
    }
  }

  Future<void> _navigateToDetail(Contact contact) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => ContactDetailScreen(contact: contact),
      ),
    );

    if (result == true) {
      _loadContacts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DemoBook'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: _showSortOptions,
            tooltip: 'Sort & Filter',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search contacts...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Stats bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatChip(
                  icon: Icons.people,
                  label: '${_contacts.length} Contacts',
                  color: Colors.blue,
                ),
                _StatChip(
                  icon: Icons.favorite,
                  label: '${_contacts.where((c) => c.isDTF).length} DTF',
                  color: Colors.pink,
                ),
                _StatChip(
                  icon: Icons.local_fire_department,
                  label: '${_contacts.where((c) => c.hotnessRating >= 8).length} Hot',
                  color: Colors.orange,
                ),
              ],
            ),
          ),

          // Contact list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredContacts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.contacts_outlined,
                              size: 64,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isNotEmpty
                                  ? 'No contacts found'
                                  : 'No contacts yet',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (_searchQuery.isEmpty)
                              Text(
                                'Tap + to add your first contact',
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                ),
                              ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadContacts,
                        child: ListView.builder(
                          padding: const EdgeInsets.only(bottom: 80),
                          itemCount: _filteredContacts.length,
                          itemBuilder: (context, index) {
                            final contact = _filteredContacts[index];
                            return ContactCard(
                              contact: contact,
                              onTap: () => _navigateToDetail(contact),
                              onDelete: () => _deleteContact(contact),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add Contact'),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
