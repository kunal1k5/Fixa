import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const List<_MetricData> metrics = <_MetricData>[
      _MetricData(icon: Icons.mark_email_unread_rounded, label: 'New Requests', value: '18'),
      _MetricData(icon: Icons.build_circle_rounded, label: 'Ongoing Repairs', value: '46'),
      _MetricData(icon: Icons.check_circle_rounded, label: 'Completed Today', value: '29'),
      _MetricData(icon: Icons.currency_rupee_rounded, label: "Today's Revenue", value: 'Rs 84,500'),
    ];

    const List<_RequestData> newRequests = <_RequestData>[
      _RequestData(
        customerName: 'Rahul Mehta',
        deviceModel: 'iPhone 13',
        issue: 'Screen damage',
        receivedAt: '10 mins ago',
      ),
      _RequestData(
        customerName: 'Neha Jain',
        deviceModel: 'Samsung S23',
        issue: 'Battery issue',
        receivedAt: '24 mins ago',
      ),
      _RequestData(
        customerName: 'Arjun Kapoor',
        deviceModel: 'OnePlus 11R',
        issue: 'Water damage',
        receivedAt: '42 mins ago',
      ),
    ];

    const List<_OngoingRepairData> activeRepairs = <_OngoingRepairData>[
      _OngoingRepairData(device: 'iPhone 12', status: 'Diagnosis completed', eta: 'ETA 5:20 PM'),
      _OngoingRepairData(device: 'Redmi Note 12', status: 'Repair in progress', eta: 'ETA 6:05 PM'),
      _OngoingRepairData(device: 'Samsung A54', status: 'Waiting for part', eta: 'ETA Tomorrow'),
    ];

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[Color(0xFFF9FBFF), Color(0xFFF2F6FF), Color(0xFFEAF0FF)],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: <Widget>[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: AdminHeader(
                    greeting: 'Welcome back 👋',
                    subtitle: 'FIXA operations overview',
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: _SectionTitle(title: 'Key metrics'),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      final _MetricData item = metrics[index];
                      return MetricCard(icon: item.icon, label: item.label, value: item.value);
                    },
                    childCount: metrics.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.22,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: _SectionTitle(title: 'New repair requests'),
                ),
              ),
              SliverList.separated(
                itemBuilder: (BuildContext context, int index) {
                  final _RequestData request = newRequests[index];
                  return Padding(
                    padding: EdgeInsets.fromLTRB(20, index == 0 ? 12 : 0, 20, 0),
                    child: RepairRequestCard(
                      customerName: request.customerName,
                      deviceModel: request.deviceModel,
                      issue: request.issue,
                      receivedAt: request.receivedAt,
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: newRequests.length,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: _SectionTitle(title: 'Ongoing repairs'),
                ),
              ),
              SliverList.separated(
                itemBuilder: (BuildContext context, int index) {
                  final _OngoingRepairData row = activeRepairs[index];
                  return Padding(
                    padding: EdgeInsets.fromLTRB(20, index == 0 ? 12 : 0, 20, 0),
                    child: _OngoingRepairCard(
                      device: row.device,
                      status: row.status,
                      eta: row.eta,
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: activeRepairs.length,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: _SectionTitle(title: 'Quick actions'),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                  child: Row(
                    children: const <Widget>[
                      Expanded(
                        child: ActionCard(
                          icon: Icons.add_task_rounded,
                          label: 'Add repair request',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ActionCard(
                          icon: Icons.list_alt_rounded,
                          label: 'View all repairs',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ActionCard(
                          icon: Icons.perm_media_rounded,
                          label: 'Manage media',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AdminHeader extends StatelessWidget {
  const AdminHeader({
    required this.greeting,
    required this.subtitle,
    super.key,
  });

  final String greeting;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                greeting,
                style: textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF132D63),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF607092),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Color(0xFF2F63E6), Color(0xFF547BEE)],
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x332F63E6), blurRadius: 14, offset: Offset(0, 7)),
            ],
          ),
          child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 28),
        ),
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x14102B7A), blurRadius: 14, offset: Offset(0, 7)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0x1A345DDE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF345DDE), size: 20),
          ),
          const Spacer(),
          Text(
            value,
            style: textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF173A7C),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: const Color(0xFF7282A3),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class RepairRequestCard extends StatelessWidget {
  const RepairRequestCard({
    required this.customerName,
    required this.deviceModel,
    required this.issue,
    required this.receivedAt,
    super.key,
  });

  final String customerName;
  final String deviceModel;
  final String issue;
  final String receivedAt;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          // Placeholder action.
        },
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x12102B7A), blurRadius: 12, offset: Offset(0, 6)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      customerName,
                      style: textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1B3A72),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    receivedAt,
                    style: textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF7D8EB1),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '$deviceModel  •  $issue',
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF5C6C8D),
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0x1A345DDE),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'View details',
                    style: textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF345DDE),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    required this.icon,
    required this.label,
    super.key,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          // Placeholder action.
        },
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFDCE6FA)),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: const Color(0xFF345DDE), size: 22),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: textTheme.labelMedium?.copyWith(
                  color: const Color(0xFF24447D),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(
        color: const Color(0xFF132D63),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _MetricData {
  const _MetricData({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;
}

class _RequestData {
  const _RequestData({
    required this.customerName,
    required this.deviceModel,
    required this.issue,
    required this.receivedAt,
  });

  final String customerName;
  final String deviceModel;
  final String issue;
  final String receivedAt;
}

class _OngoingRepairData {
  const _OngoingRepairData({
    required this.device,
    required this.status,
    required this.eta,
  });

  final String device;
  final String status;
  final String eta;
}

class _OngoingRepairCard extends StatelessWidget {
  const _OngoingRepairCard({
    required this.device,
    required this.status,
    required this.eta,
  });

  final String device;
  final String status;
  final String eta;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.smartphone_rounded, color: Color(0xFF345DDE), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              device,
              style: textTheme.bodyLarge?.copyWith(
                color: const Color(0xFF1D3A71),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0x1A345DDE),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              status,
              style: textTheme.labelSmall?.copyWith(
                color: const Color(0xFF345DDE),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            eta,
            style: textTheme.labelSmall?.copyWith(
              color: const Color(0xFF7383A5),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
