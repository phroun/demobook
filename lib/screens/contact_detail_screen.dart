import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../models/contact.dart';
import '../services/database_service.dart';
import '../widgets/star_rating.dart';
import '../widgets/hotness_slider.dart';
import '../widgets/dtf_toggle.dart';
import 'contact_form_screen.dart';

class ContactDetailScreen extends StatefulWidget {
  final Contact contact;

  const ContactDetailScreen({super.key, required this.contact});

  @override
  State<ContactDetailScreen> createState() => _ContactDetailScreenState();
}

class _ContactDetailScreenState extends State<ContactDetailScreen> {
  late Contact _contact;
  final DatabaseService _databaseService = DatabaseService();
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _contact = widget.contact;
  }

  Future<void> _refreshContact() async {
    if (_contact.id != null) {
      final updated = await _databaseService.getContact(_contact.id!);
      if (updated != null && mounted) {
        setState(() {
          _contact = updated;
          _hasChanges = true;
        });
      }
    }
  }

  String _getInitials() {
    final first = _contact.firstName.isNotEmpty ? _contact.firstName[0] : '';
    final last = _contact.lastName.isNotEmpty ? _contact.lastName[0] : '';
    return '$first$last'.toUpperCase();
  }

  Color _getAvatarColor() {
    final hash = _contact.fullName.hashCode;
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.indigo,
      Colors.cyan,
      Colors.pink,
    ];
    return colors[hash.abs() % colors.length];
  }

  Future<void> _makePhoneCall() async {
    if (_contact.phone != null) {
      final uri = Uri.parse('tel:${_contact.phone}');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  Future<void> _sendEmail() async {
    if (_contact.email != null) {
      final uri = Uri.parse('mailto:${_contact.email}');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  Future<void> _sendSMS() async {
    if (_contact.phone != null) {
      final uri = Uri.parse('sms:${_contact.phone}');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  Future<void> _shareContact() async {
    final buffer = StringBuffer();
    buffer.writeln('${_contact.fullName}');
    if (_contact.phone != null) buffer.writeln('Phone: ${_contact.phone}');
    if (_contact.email != null) buffer.writeln('Email: ${_contact.email}');
    if (_contact.address != null) buffer.writeln('Address: ${_contact.address}');

    await Share.share(buffer.toString(), subject: _contact.fullName);
  }

  Future<void> _editContact() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => ContactFormScreen(contact: _contact),
      ),
    );

    if (result == true) {
      _refreshContact();
    }
  }

  Future<void> _deleteContact() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Contact'),
        content: Text('Are you sure you want to delete ${_contact.fullName}?'),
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

    if (confirm == true && _contact.id != null) {
      await _databaseService.deleteContact(_contact.id!);
      if (mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop && _hasChanges) {
          // Return true to indicate changes were made
        }
      },
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            // App Bar with avatar
            SliverAppBar(
              expandedHeight: 200,
              pinned: true,
              backgroundColor: _getAvatarColor(),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context, _hasChanges),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.share, color: Colors.white),
                  onPressed: _shareContact,
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.white),
                  onPressed: _editContact,
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.white),
                  onPressed: _deleteContact,
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        _getAvatarColor(),
                        _getAvatarColor().withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child: Text(
                            _getInitials(),
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: _getAvatarColor(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _contact.fullName,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        if (_contact.isDTF)
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.pink,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.favorite, color: Colors.white, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  'DTF',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Contact details
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Quick Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ActionButton(
                          icon: Icons.phone,
                          label: 'Call',
                          color: Colors.green,
                          enabled: _contact.phone != null,
                          onTap: _makePhoneCall,
                        ),
                        _ActionButton(
                          icon: Icons.message,
                          label: 'Text',
                          color: Colors.blue,
                          enabled: _contact.phone != null,
                          onTap: _sendSMS,
                        ),
                        _ActionButton(
                          icon: Icons.email,
                          label: 'Email',
                          color: Colors.orange,
                          enabled: _contact.email != null,
                          onTap: _sendEmail,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Contact Info Section
                    if (_contact.email != null || _contact.phone != null || _contact.address != null)
                      _DetailSection(
                        title: 'Contact Info',
                        children: [
                          if (_contact.phone != null)
                            _DetailTile(
                              icon: Icons.phone,
                              title: 'Phone',
                              subtitle: _contact.phone!,
                              onTap: _makePhoneCall,
                            ),
                          if (_contact.email != null)
                            _DetailTile(
                              icon: Icons.email,
                              title: 'Email',
                              subtitle: _contact.email!,
                              onTap: _sendEmail,
                            ),
                          if (_contact.address != null)
                            _DetailTile(
                              icon: Icons.location_on,
                              title: 'Address',
                              subtitle: _contact.address!,
                            ),
                        ],
                      ),

                    const SizedBox(height: 16),

                    // Ratings Section
                    _DetailSection(
                      title: 'Ratings',
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.people, color: Colors.green),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'Friend Rating',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    const Spacer(),
                                    FriendRating(
                                      rating: _contact.friendRating,
                                      readOnly: true,
                                      size: 20,
                                    ),
                                  ],
                                ),
                                const Divider(height: 24),
                                Row(
                                  children: [
                                    const Icon(Icons.warning, color: Colors.red),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'Enemy Rating',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    const Spacer(),
                                    EnemyRating(
                                      rating: _contact.enemyRating,
                                      readOnly: true,
                                      size: 20,
                                    ),
                                  ],
                                ),
                                const Divider(height: 24),
                                HotnessSlider(
                                  value: _contact.hotnessRating,
                                  readOnly: true,
                                ),
                                const Divider(height: 24),
                                DTFToggle(
                                  value: _contact.isDTF,
                                  readOnly: true,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (_contact.notes != null && _contact.notes!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _DetailSection(
                        title: 'Notes',
                        children: [
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.notes, color: Colors.grey.shade600),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _contact.notes!,
                                      style: TextStyle(color: Colors.grey.shade700),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: 16),

                    // Metadata
                    Card(
                      color: Colors.grey.shade100,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Added: ${_formatDate(_contact.createdAt)}',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Last updated: ${_formatDate(_contact.updatedAt)}',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} at ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool enabled;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    this.enabled = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: enabled ? color.withOpacity(0.1) : Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: enabled ? color : Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: enabled ? color : Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _DetailTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: onTap != null ? const Icon(Icons.chevron_right) : null,
        onTap: onTap,
      ),
    );
  }
}
