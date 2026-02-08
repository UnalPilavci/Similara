import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../logic/history_provider.dart';
import '../models/history_model.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Analiz Geçmişi",
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1E1E2C),
              Color(0xFF2D2D44),
            ],
          ),
        ),
        child: SafeArea(
          child: history.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            itemCount: history.length,
            itemBuilder: (context, index) {
              final item = history[index];
              return _buildModernHistoryCard(context, ref, item, index);
            },
          ),
        ),
      ),
    );
  }
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.03),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.history_toggle_off_rounded,
              size: 80,
              color: Colors.white.withValues(alpha: 0.2),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Henüz kayıt bulunmuyor",
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Yaptığınız analizleri kaydettiğinizde\nburada görünecek.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(color: Colors.white30, fontSize: 14),
          ),
        ],
      ),
    );
  }
  Widget _buildModernHistoryCard(BuildContext context, WidgetRef ref, ComparisonHistory item, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Dismissible(
        key: UniqueKey(),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 25),
          decoration: BoxDecoration(
            color: Colors.redAccent.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text("Sil", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              const Icon(Icons.delete_outline_rounded, color: Colors.white),
            ],
          ),
        ),
        onDismissed: (_) {
          ref.read(historyProvider.notifier).deleteRecord(index);
        },
        child: GestureDetector(
          onTap: () {
            Navigator.pop(context, item);
          },
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_today_rounded, size: 14, color: Colors.white38),
                        const SizedBox(width: 6),
                        Text(
                          _formatDate(item.dateTime),
                          style: GoogleFonts.inter(fontSize: 13, color: Colors.white54, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    _buildScoreBadge(item.similarity),
                  ],
                ),

                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTextPreviewColumn("Kaynak", item.sourceText, Icons.input)),
                    Container(
                      height: 30,
                      width: 1,
                      color: Colors.white10,
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                    ),
                    Expanded(child: _buildTextPreviewColumn("Hedef", item.targetText, Icons.output)),
                  ],
                ),

                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Detayları Gör", style: GoogleFonts.inter(fontSize: 11, color: Colors.indigoAccent)),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 10, color: Colors.indigoAccent),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScoreBadge(double percentage) {
    Color color = _getColor(percentage);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
              percentage >= 80 ? Icons.check_circle_rounded : Icons.analytics_outlined,
              size: 14,
              color: color
          ),
          const SizedBox(width: 6),
          Text(
            "%${percentage.toStringAsFixed(1)}",
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextPreviewColumn(String label, String text, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 12, color: Colors.white30),
            const SizedBox(width: 4),
            Text(label, style: GoogleFonts.inter(fontSize: 11, color: Colors.white38)),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          text.replaceAll('\n', ' '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(
            color: Colors.white70,
            fontSize: 14,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Color _getColor(double percentage) {
    if (percentage >= 80) return const Color(0xFF4CAF50);
    if (percentage >= 50) return const Color(0xFFFFC107);
    return const Color(0xFFFF5252);
  }

  String _formatDate(DateTime dt) {
    final months = ["Oca", "Şub", "Mar", "Nis", "May", "Haz", "Tem", "Ağu", "Eyl", "Eki", "Kas", "Ara"];
    return "${dt.day} ${months[dt.month - 1]} • ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
  }
}