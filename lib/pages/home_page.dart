import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import '../logic/comparison_provider.dart';
import '../logic/history_provider.dart';
import '../models/history_model.dart';
import '../components/diff_viewer.dart';
import '../components/similarity_gauge.dart';
import '../services/ocr_service.dart';
import 'history_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late TextEditingController _controller1;
  late TextEditingController _controller2;
  static const int maxChars = 500;

  @override
  void initState() {
    super.initState();
    _controller1 = TextEditingController();
    _controller2 = TextEditingController();
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          child: Column(
            children: [
              _buildCustomAppBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: _buildModernModeSelector()),
                      const SizedBox(height: 30),
                      _buildInputCard(),
                      const SizedBox(height: 30),
                      Consumer(
                        builder: (context, ref, child) {
                          final state = ref.watch(comparisonProvider);

                          if (state.isLoading) {
                            return const Center(
                              child: CircularProgressIndicator(color: Colors.indigoAccent),
                            );
                          } else if (state.result != null) {
                            return _buildResultSection(state);
                          }
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 40),
                              child: Column(
                                children: [
                                  Icon(Icons.compare_arrows_rounded, size: 48, color: Colors.white.withValues(alpha: 0.1)),
                                  const SizedBox(height: 10),
                                  Text(
                                    "Karşılaştırmak için metin girin veya tarayın",
                                    style: GoogleFonts.inter(color: Colors.white24),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 50),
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
  Widget _buildCustomAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildGlassIconButton(
            icon: Icons.history_rounded,
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistoryPage()),
              );
              if (!mounted) return;
              if (result != null && result is ComparisonHistory) {
                setState(() {
                  _controller1.text = result.sourceText;
                  _controller2.text = result.targetText;
                });
                ref.read(comparisonProvider.notifier).onTextChanged(
                  result.sourceText,
                  result.targetText,
                );
              }
            },
          ),
          Text(
            "Similara",
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              color: Colors.white,
            ),
          ),
          _buildGlassIconButton(
            icon: Icons.refresh_rounded,
            onTap: _clearFields,
          ),
        ],
      ),
    );
  }
  Widget _buildModernModeSelector() {
    final state = ref.watch(comparisonProvider);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleItem("Karakter", !state.isWordMode),
          _buildToggleItem("Kelime", state.isWordMode),
        ],
      ),
    );
  }

  Widget _buildToggleItem(String title, bool isActive) {
    return GestureDetector(
      onTap: () => ref.read(comparisonProvider.notifier).toggleMode(_controller1.text, _controller2.text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Colors.indigoAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
          boxShadow: isActive
              ? [BoxShadow(color: Colors.indigoAccent.withValues(alpha: 0.4), blurRadius: 8, offset: const Offset(0, 4))]
              : [],
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white38,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
  Widget _buildInputCard() {
    return Column(
      children: [
        _buildModernTextField(_controller1, "Kaynak Metin", Icons.source_rounded),
        const SizedBox(height: 16),
        _buildModernTextField(_controller2, "Hedef Metin", Icons.output_rounded),
      ],
    );
  }

  Widget _buildModernTextField(TextEditingController controller, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  label,
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.w600)
              ),
              GestureDetector(
                onTap: () => _scanText(controller),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      color: Colors.indigoAccent.withValues(alpha: 0.2),
                      shape: BoxShape.circle
                  ),
                  child: const Icon(Icons.document_scanner_rounded, size: 14, color: Colors.indigoAccent),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF151520),
              ),
              child: TextField(
                controller: controller,
                maxLines: 4,
                minLines: 1,
                maxLength: maxChars,
                style: GoogleFonts.inter(color: Colors.white, fontSize: 15, height: 1.5),
                cursorColor: Colors.indigoAccent,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  hintText: "Metni buraya girin...",
                  hintStyle: GoogleFonts.inter(color: Colors.white24),
                  counterText: "",
                ),
                onChanged: (_) => _triggerComparison(),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildResultSection(dynamic state) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigoAccent.withValues(alpha: 0.1), Colors.purpleAccent.withValues(alpha: 0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.indigoAccent.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: [
              Text("Benzerlik Skoru", style: GoogleFonts.inter(color: Colors.white60, fontSize: 14)),
              const SizedBox(height: 15),
              SimilarityGauge(percentage: state.result!.similarityPercentage),
            ],
          ),
        ),
        const SizedBox(height: 25),
        DiffViewer(segments: state.result!.segments),
        const SizedBox(height: 25),
        _buildGlassInfoBar(state.result!.distance, state.isWordMode),
        const SizedBox(height: 25),
        Row(
          children: [
            Expanded(child: _buildActionButton("Paylaş", Icons.share_rounded, Colors.white, Colors.indigoAccent, () async {
              final mode = state.isWordMode ? "Kelime" : "Karakter";
              final shareText = "📊 *Similara Raporu*\nMod: $mode\nBenzerlik: %${state.result!.similarityPercentage.toStringAsFixed(2)}\n📱 Similara";
              await SharePlus.instance.share(ShareParams(text: shareText, subject: 'Similara Sonuç'));
            })),
            const SizedBox(width: 15),
            Expanded(child: _buildActionButton("Kaydet", Icons.bookmark_rounded, Colors.indigoAccent, Colors.white.withValues(alpha: 0.1), () {
              ref.read(historyProvider.notifier).addRecord(
                s1: _controller1.text,
                s2: _controller2.text,
                similarity: state.result!.similarityPercentage,
              );
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Kaydedildi!"), backgroundColor: Colors.green));
            })),
          ],
        )
      ],
    );
  }
  Widget _buildGlassIconButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Icon(icon, color: Colors.white70, size: 20),
      ),
    );
  }

  Widget _buildGlassInfoBar(int distance, bool isWordMode) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(isWordMode ? "Kelime Farkı" : "Levenshtein Mesafesi", style: GoogleFonts.inter(color: Colors.white54)),
          Text("$distance", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color textColor, Color bgColor, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
  Future<void> _scanText(TextEditingController controller) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E2C),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(leading: const Icon(Icons.camera_alt_rounded, color: Colors.white), title: const Text("Kamera", style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(context); _processOcr(controller, fromCamera: true); }),
            ListTile(leading: const Icon(Icons.photo_library_rounded, color: Colors.white), title: const Text("Galeri", style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(context); _processOcr(controller, fromCamera: false); }),
          ],
        ),
      ),
    );
  }

  Future<void> _processOcr(TextEditingController controller, {required bool fromCamera}) async {
    final text = await OcrService.pickAndRecognize(fromCamera: fromCamera);
    if (!mounted) return;
    if (text != null && text.isNotEmpty) {
      setState(() => controller.text = text);
      _triggerComparison();
    }
  }

  void _triggerComparison() {
    ref.read(comparisonProvider.notifier).onTextChanged(_controller1.text, _controller2.text);
  }

  void _clearFields() {
    _controller1.clear();
    _controller2.clear();
    ref.read(comparisonProvider.notifier).onTextChanged("", "");
  }
}