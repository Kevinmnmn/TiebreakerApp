import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionService>(context).currentResult;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0F),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0A0F),
          elevation: 0,
          leading: IconButton(
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white.withOpacity(0.06),
              ),
              child: const Icon(Icons.arrow_back_rounded,
                  color: Colors.white, size: 18),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Analysis Complete',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                result?.decision ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.35),
                ),
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(52),
            child: Container(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(14),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C3EE8), Color(0xFFB06EF5)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C3EE8).withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withOpacity(0.4),
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                tabs: const [
                  Tab(text: 'Pros / Cons'),
                  Tab(text: 'Compare'),
                  Tab(text: 'SWOT'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _AnalysisTab(content: result!.prosAndcons, icon: Icons.compare_arrows_rounded),
            _AnalysisTab(content: result.comparisonTable, icon: Icons.table_chart_rounded),
            _AnalysisTab(content: result.swotAnalysis, icon: Icons.grid_view_rounded),
          ],
        ),
      ),
    );
  }
}

class _AnalysisTab extends StatelessWidget {
  final String content;
  final IconData icon;

  const _AnalysisTab({required this.content, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0A0A0F),
      child: Markdown(
        data: content,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        styleSheet: MarkdownStyleSheet(
          h3: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          ),
          h2: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
          p: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 15,
            height: 1.65,
          ),
          strong: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          em: TextStyle(
            color: const Color(0xFF9B6EF5).withOpacity(0.9),
            fontStyle: FontStyle.italic,
          ),
          listBullet: TextStyle(
            color: const Color(0xFF9B6EF5).withOpacity(0.8),
          ),
          tableBody: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 14,
          ),
          tableHead: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          tableBorder: TableBorder.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
          tableColumnWidth: const FlexColumnWidth(),
          tableCellsPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          blockquoteDecoration: BoxDecoration(
            color: const Color(0xFF6C3EE8).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border(
              left: BorderSide(
                  color: const Color(0xFF9B6EF5).withOpacity(0.6), width: 3),
            ),
          ),
          blockquote: TextStyle(
            color: Colors.white.withOpacity(0.65),
            fontSize: 14,
            fontStyle: FontStyle.italic,
          ),
          codeblockDecoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
          ),
          horizontalRuleDecoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
            ),
          ),
        ),
      ),
    );
  }
}